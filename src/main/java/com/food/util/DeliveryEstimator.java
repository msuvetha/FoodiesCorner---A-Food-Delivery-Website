/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */
package com.food.util;

import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.time.Duration;
import java.time.LocalTime;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/*
 * DeliveryEstimator
 * -----------------
 * Calculates the estimated delivery time of an order.
 *
 * The estimate is made of these parts:
 *
 *   1. Preparation time   - the kitchen needs time, more items = more time
 *   2. Restaurant rush    - how many orders this restaurant already has waiting
 *   3. Rider pickup       - a fixed 5 minutes to find a rider and collect the food
 *   4. Travel time        - real road distance from the restaurant to the customer,
 *                           made longer in peak hours (traffic)
 *
 *   total = preparation + rush + pickup + travel
 *
 * The road distance comes from two free map services (no API key needed):
 *   - Nominatim (OpenStreetMap) turns an address into latitude / longitude
 *   - OSRM calculates the road route between the two points
 * If the internet or the map service is not available, the estimate still
 * works using the delivery time saved in the database.
 *
 * Designed and developed by Suvetha.
 */
public class DeliveryEstimator {

    // ---------- the answer that is sent back ----------
    public static class Result {
        public int minMinutes;          // for example 35
        public int maxMinutes;          // for example 40  ->  "35-40 min"
        public double distanceKm = -1;  // -1 means "not known"
        public boolean liveRoute;       // true when the distance came from the map service
        public boolean peakHour;        // true during lunch / dinner / office rush
        public int busyOrders;          // orders waiting at the restaurant
        public int prepMinutes;
        public int travelMinutes;
    }

    private static final String USER_AGENT = "FoodiesCorner/1.0 (student project)";
    private static final HttpClient CLIENT = HttpClient.newBuilder()
            .connectTimeout(Duration.ofSeconds(4))
            .build();

    // remember answers so the map service is not called again and again
    private static final double[] NOT_FOUND = new double[0];
    private static final Map<String, double[]> geoCache = new ConcurrentHashMap<>();
    private static final Map<String, double[]> routeCache = new ConcurrentHashMap<>();
    private static long lastGeocodeCall = 0;


    /* ====================================================
       PART 1: the calculation (no internet needed)
       ==================================================== */

    /*
     * baseMinutes    delivery time saved in the database for the restaurant
     * itemCount      total number of food items in the cart
     * busyOrders     pending orders of this restaurant in the last 30 minutes
     * distanceKm     road distance, or -1 if not known
     * routeMinutes   driving time from the map service, or -1 if not known
     * now            current time (used to find peak hours)
     */
    public static Result estimate(int baseMinutes, int itemCount, int busyOrders,
                                  double distanceKm, double routeMinutes, LocalTime now) {

        Result r = new Result();
        r.peakHour = isPeakHour(now);
        r.busyOrders = busyOrders;
        r.distanceKm = distanceKm;
        r.liveRoute = distanceKm >= 0;

        // 1. preparation: 10 minutes for the first item + 2 minutes for every extra item (max 25)
        int items = Math.max(itemCount, 1);
        double prep = Math.min(10 + (items - 1) * 2, 25);

        // 2. restaurant rush: 2 minutes for every waiting order (max 12)
        double rush = Math.min(busyOrders * 2, 12);

        // 3. rider pickup
        double pickup = 5;

        // 4. travel time
        double trafficFactor;                       // a bike is slower than the car route
        if (r.peakHour) {
            trafficFactor = 1.6;                    // heavy traffic
        } else if (now.getHour() >= 23 || now.getHour() < 6) {
            trafficFactor = 1.05;                   // empty roads at night
        } else {
            trafficFactor = 1.25;                   // normal day traffic
        }

        double travel;
        if (routeMinutes >= 0) {
            travel = routeMinutes * trafficFactor;                       // best: real route time
        } else if (distanceKm >= 0) {
            travel = distanceKm / (r.peakHour ? 15.0 : 22.0) * 60;       // only distance known
        } else {
            travel = Math.max(5, baseMinutes - 15);                      // nothing known: use database value
        }

        int total = (int) Math.round(prep + rush + pickup + travel);
        total = Math.max(15, Math.min(total, 120));

        r.prepMinutes = (int) Math.round(prep);
        r.travelMinutes = (int) Math.round(travel);
        r.minMinutes = total;
        r.maxMinutes = total + (r.peakHour ? 8 : 5);
        return r;
    }

    // Lunch 12:00-14:30, dinner 17:30-21:30 and morning 8:00-10:30 are busy times
    public static boolean isPeakHour(LocalTime t) {
        int m = t.getHour() * 60 + t.getMinute();
        return (m >= 480 && m <= 630) || (m >= 720 && m <= 870) || (m >= 1050 && m <= 1290);
    }


    /* ====================================================
       PART 2: road distance from the map services
       ==================================================== */

    /*
     * Returns { distanceKm, driveMinutes } or null when the distance could not be found.
     * driveMinutes is -1 when only the straight line distance is known.
     */
    public static double[] route(String restaurantAddress, List<String> customerAddresses) {

        double[] from = geocode(restaurantAddress);
        if (from == null) {
            return null;
        }

        // try the full address first, then simpler ones (pincode, city)
        double[] to = null;
        for (String candidate : customerAddresses) {
            to = geocode(candidate);
            if (to != null) {
                break;
            }
        }
        if (to == null) {
            return null;
        }

        String key = from[0] + "," + from[1] + ">" + to[0] + "," + to[1];
        double[] cached = routeCache.get(key);
        if (cached != null) {
            return cached;
        }

        double[] result = null;
        try {
            // OSRM wants longitude first, then latitude
            String url = "https://router.project-osrm.org/route/v1/driving/"
                    + from[1] + "," + from[0] + ";" + to[1] + "," + to[0] + "?overview=false";
            String body = get(url);
            Double meters = firstNumber(body, "\"distance\"\\s*:\\s*([0-9.]+)");
            Double seconds = firstNumber(body, "\"duration\"\\s*:\\s*([0-9.]+)");
            if (meters != null && seconds != null) {
                result = new double[] { meters / 1000.0, seconds / 60.0 };
            }
        } catch (Exception e) {
            // map service is down: use the straight line distance instead
        }

        if (result == null) {
            // straight line x 1.3 is a good guess for the road distance
            result = new double[] { straightLineKm(from, to) * 1.3, -1 };
        }
        routeCache.put(key, result);
        return result;
    }

    // address text -> { latitude, longitude }, or null if the address is not found
    private static double[] geocode(String address) {
        if (address == null || address.trim().isEmpty()) {
            return null;
        }
        String key = address.trim().toLowerCase();
        double[] cached = geoCache.get(key);
        if (cached != null) {
            return cached == NOT_FOUND ? null : cached;
        }

        double[] found = NOT_FOUND;
        try {
            waitForNominatim();
            String url = "https://nominatim.openstreetmap.org/search?format=json&limit=1&q="
                    + URLEncoder.encode(address, StandardCharsets.UTF_8);
            String body = get(url);
            Double lat = firstNumber(body, "\"lat\"\\s*:\\s*\"(-?[0-9.]+)\"");
            Double lon = firstNumber(body, "\"lon\"\\s*:\\s*\"(-?[0-9.]+)\"");
            if (lat != null && lon != null) {
                found = new double[] { lat, lon };
            }
        } catch (Exception e) {
            return null;                       // no internet: do not remember the failure
        }
        geoCache.put(key, found);
        return found == NOT_FOUND ? null : found;
    }

    // Nominatim allows only 1 request per second, so we wait between calls
    private static synchronized void waitForNominatim() throws InterruptedException {
        long wait = 1100 - (System.currentTimeMillis() - lastGeocodeCall);
        if (wait > 0) {
            Thread.sleep(wait);
        }
        lastGeocodeCall = System.currentTimeMillis();
    }

    private static String get(String url) throws Exception {
        HttpRequest request = HttpRequest.newBuilder(URI.create(url))
                .timeout(Duration.ofSeconds(5))
                .header("User-Agent", USER_AGENT)
                .header("Accept-Language", "en")
                .GET()
                .build();
        HttpResponse<String> response = CLIENT.send(request, HttpResponse.BodyHandlers.ofString());
        if (response.statusCode() != 200) {
            throw new Exception("map service returned " + response.statusCode());
        }
        return response.body();
    }

    // finds the first number that matches the pattern inside a text
    private static Double firstNumber(String text, String regex) {
        Matcher m = Pattern.compile(regex).matcher(text);
        return m.find() ? Double.valueOf(m.group(1)) : null;
    }

    // distance between two latitude / longitude points (haversine formula)
    private static double straightLineKm(double[] a, double[] b) {
        double dLat = Math.toRadians(b[0] - a[0]);
        double dLon = Math.toRadians(b[1] - a[1]);
        double h = Math.sin(dLat / 2) * Math.sin(dLat / 2)
                + Math.cos(Math.toRadians(a[0])) * Math.cos(Math.toRadians(b[0]))
                * Math.sin(dLon / 2) * Math.sin(dLon / 2);
        return 6371 * 2 * Math.atan2(Math.sqrt(h), Math.sqrt(1 - h));
    }
}