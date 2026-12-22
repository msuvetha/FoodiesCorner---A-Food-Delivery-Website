/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */
package com.food.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

import com.food.DAOImpl.RestaurantDAOImpl;
import com.food.DB.DBConnection;
import com.food.model.Cart;
import com.food.model.CartItem;
import com.food.model.Restaurant;
import com.food.model.User;
import com.food.util.DeliveryEstimator;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/*
 * EstimateServlet
 * ---------------
 * Gives the LIVE estimated delivery time as JSON.
 * The checkout page (js/eta.js) calls it:   estimate?address=...&city=...&pincode=...
 *
 * It collects the live facts:
 *   - restaurant      from the session (restaurantID) + RestaurantDAOImpl
 *   - items in cart   from the session cart
 *   - restaurant rush pending orders of this restaurant in the last 30 minutes (database)
 *   - customer place  from the checkout form (or the saved profile address)
 *   - current time    to find peak hours
 * and gives them to DeliveryEstimator, which does the calculation.
 *
 * Designed and developed by Suvetha.
 */
@WebServlet("/estimate")
public class EstimateServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
                         throws ServletException, IOException {

        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");
        resp.setHeader("Cache-Control", "no-store");
        PrintWriter out = resp.getWriter();

        // 1. who is asking, and what is in the cart?
        HttpSession session = req.getSession(false);
        Integer restaurantId = (session == null) ? null : (Integer) session.getAttribute("restaurantID");
        if (restaurantId == null) {
            out.print("{\"error\":\"no restaurant in cart\"}");
            return;
        }

        Restaurant restaurant = new RestaurantDAOImpl().getRestaurant(restaurantId);
        if (restaurant == null) {
            out.print("{\"error\":\"restaurant not found\"}");
            return;
        }

        int itemCount = 0;
        Cart cart = (Cart) session.getAttribute("cart");
        if (cart != null) {
            for (CartItem item : cart.getItems().values()) {
                itemCount += item.getQuantity();
            }
        }

        // 2. how busy is the restaurant right now?
        int busyOrders = countBusyOrders(restaurantId);

        // 3. where does the customer live?
        String address = clean(req.getParameter("address"));
        String city = clean(req.getParameter("city"));
        String pincode = clean(req.getParameter("pincode"));

        List<String> places = new ArrayList<>();
        if (!address.isEmpty() || !city.isEmpty() || !pincode.isEmpty()) {
            if (!address.isEmpty()) {
                places.add(address + ", " + city + " " + pincode + ", India");   // full address
            }
            if (!pincode.isEmpty()) {
                places.add(pincode + ", " + city + ", India");                   // pincode area
            }
            if (!city.isEmpty()) {
                places.add(city + ", India");                                    // only the city
            }
        } else {
            User user = (User) session.getAttribute("user");                     // saved profile address
            if (user != null && user.getAddress() != null && !user.getAddress().trim().isEmpty()) {
                places.add(user.getAddress() + ", India");
            }
        }

        // 4. road distance (only if we have a place)
        double distanceKm = -1;
        double driveMinutes = -1;
        if (!places.isEmpty()) {
            double[] route = DeliveryEstimator.route(restaurant.getAddress() + ", India", places);
            if (route != null) {
                distanceKm = route[0];
                driveMinutes = route[1];
            }
        }

        // 5. calculate
        DeliveryEstimator.Result r = DeliveryEstimator.estimate(
                restaurant.getDeliveryTime(), itemCount, busyOrders,
                distanceKm, driveMinutes, LocalTime.now());

        out.print(String.format(Locale.US,
                "{\"min\":%d,\"max\":%d,\"distanceKm\":%.1f,\"live\":%b,\"peak\":%b,"
              + "\"busy\":%d,\"prep\":%d,\"travel\":%d,\"items\":%d}",
                r.minMinutes, r.maxMinutes, r.distanceKm, r.liveRoute, r.peakHour,
                r.busyOrders, r.prepMinutes, r.travelMinutes, itemCount));
    }

    // counts the "Pending" orders of this restaurant placed in the last 30 minutes
    private int countBusyOrders(int restaurantId) {
        String sql = "SELECT COUNT(*) FROM `Order` "
                   + "WHERE RestaurantID = ? AND Status = 'Pending' "
                   + "AND OrderDate >= (NOW() - INTERVAL 30 MINUTE)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, restaurantId);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();           // if the database fails, we simply use 0
        }
        return 0;
    }

    // null -> "", and removes extra spaces
    private String clean(String text) {
        return (text == null) ? "" : text.trim();
    }
}