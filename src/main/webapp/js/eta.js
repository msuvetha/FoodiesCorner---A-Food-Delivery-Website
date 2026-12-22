/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */
/* ==========================================================
   eta.js  -  LIVE estimated delivery time on the checkout page
   Designed and developed by Suvetha.

   What it does:
     1. asks the server (EstimateServlet, url: estimate) for the delivery time
     2. shows it in the "Estimated Delivery Time" box, e.g.  "38-43 min, arrives by 3:45 PM"
     3. asks again when the customer types the address / city / pincode
     4. asks again every minute, so the time stays live
   ========================================================== */

(function () {

    // --- find the boxes on the checkout page ---
    var estimateText = document.querySelector(".delivery-estimate p");      // big box at the bottom
    var addressInput = document.getElementById("address");
    var cityInput = document.getElementById("city");
    var pincodeInput = document.getElementById("pincode");

    if (!estimateText) {
        return;                       // this is not the checkout page, do nothing
    }

    // the small line in the restaurant box: "Estimated Delivery Time: 30"
    var smallLine = null;
    var strongTags = document.querySelectorAll(".restaurant-info p strong");
    for (var i = 0; i < strongTags.length; i++) {
        if (strongTags[i].textContent.indexOf("Estimated Delivery Time") !== -1) {
            smallLine = strongTags[i].parentNode;
        }
    }

    // --- find the project name, so the URL works from any page ---
    // this script is loaded from ".../FoodiesCorner/js/eta.js", so we cut off "js/eta.js"
    var scriptUrl = document.currentScript ? document.currentScript.src : "";
    var baseUrl = scriptUrl.replace(/js\/eta\.js.*$/, "");
    if (baseUrl === "") {
        baseUrl = window.location.pathname.replace(/[^\/]*$/, "");
    }

    // --- small style for the live box ---
    var style = document.createElement("style");
    style.textContent =
        ".eta-main{display:flex;flex-wrap:wrap;align-items:baseline;gap:6px 12px;line-height:1.4}" +
        ".eta-time{font-size:1.5em;font-weight:800;color:var(--or,#ff6a13)}" +
        ".eta-arrive{font-weight:600}" +
        ".eta-live{display:inline-flex;align-items:center;gap:6px;font-size:.72em;font-weight:800;letter-spacing:.6px;color:#1f9d55}" +
        ".eta-live::before{content:'';width:8px;height:8px;border-radius:50%;background:#1f9d55;animation:eta-blink 1.2s ease-in-out infinite}" +
        ".eta-detail{display:block;margin-top:4px;font-size:.85em;opacity:.8}" +
        ".eta-busy{opacity:.55}" +
        "@keyframes eta-blink{0%,100%{opacity:1}50%{opacity:.25}}";
    document.head.appendChild(style);

    // --- ask the server and show the answer ---
    var lastRequest = 0;

    function updateEstimate() {
        var requestNumber = ++lastRequest;                 // ignore old answers that arrive late
        estimateText.classList.add("eta-busy");

        var url = baseUrl + "estimate"
            + "?address=" + encodeURIComponent(addressInput ? addressInput.value : "")
            + "&city=" + encodeURIComponent(cityInput ? cityInput.value : "")
            + "&pincode=" + encodeURIComponent(pincodeInput ? pincodeInput.value : "");

        fetch(url, { credentials: "same-origin" })
            .then(function (response) { return response.json(); })
            .then(function (data) {
                if (requestNumber !== lastRequest) { return; }
                estimateText.classList.remove("eta-busy");
                if (data.error) { return; }                // keep the old text
                showEstimate(data);
            })
            .catch(function () {
                estimateText.classList.remove("eta-busy");  // server not reachable: keep the old text
            });
    }

    function showEstimate(data) {
        // clock time when the food arrives (uses the customer's own clock)
        var arrive = new Date(Date.now() + data.max * 60000);
        var arriveText = arrive.toLocaleTimeString([], { hour: "numeric", minute: "2-digit" });

        // small explanation line
        var details = [];
        if (data.distanceKm >= 0) { details.push(data.distanceKm + " km away"); }
        if (data.peak) { details.push("peak hours, roads are busy"); }
        if (data.busy > 0) { details.push(data.busy + " orders ahead at the restaurant"); }
        if (data.items > 0) { details.push(data.items + (data.items === 1 ? " item" : " items") + " to prepare"); }

        estimateText.innerHTML =
            '<span class="eta-main">' +
                '<span class="eta-time">' + data.min + "-" + data.max + " min</span>" +
                '<span class="eta-arrive">arrives by ' + arriveText + "</span>" +
                '<span class="eta-live">LIVE</span>' +
            "</span>" +
            '<span class="eta-detail">' + details.join(" &middot; ") + "</span>";

        if (smallLine) {
            smallLine.innerHTML = "<strong>Estimated Delivery Time:</strong> " + data.min + "-" + data.max + " min";
        }
    }

    // --- when to ask again ---
    var timer = null;
    function askLater() {                                   // wait until the customer stops typing
        clearTimeout(timer);
        timer = setTimeout(updateEstimate, 900);
    }

    var inputs = [addressInput, cityInput, pincodeInput];
    for (var k = 0; k < inputs.length; k++) {
        if (inputs[k]) {
            inputs[k].addEventListener("input", askLater);
        }
    }

    // every minute, only while the tab is open on screen
    setInterval(function () {
        if (!document.hidden) { updateEstimate(); }
    }, 60000);

    updateEstimate();                                       // first time, when the page opens
})();