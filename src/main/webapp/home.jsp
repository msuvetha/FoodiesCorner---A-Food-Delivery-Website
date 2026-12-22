<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!-- import the List class and our Restaurant model class -->
<%@ page import="java.util.List , com.food.model.Restaurant" %>

<%
    /* HomeServlet puts the restaurant list inside the request object.
       Here we take it out again. */
    List<Restaurant> allRestaurants =
        (List<Restaurant>) request.getAttribute("allRestaurants");

    /* this avoids a null pointer exception when the list is empty */
    int totalRestaurants = (allRestaurants != null) ? allRestaurants.size() : 0;
%>

<!DOCTYPE html>
<html lang="en">
<head>
<%-- Foodies Corner | Copyright (c) 2026 Suvetha. All rights reserved. | Designed and developed by Suvetha. --%>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="author" content="Suvetha">
<meta name="copyright" content="Foodies Corner - Suvetha. All rights reserved.">
<title>Foodies Corner - Good Food. Good Mood.</title>

<!-- Google Fonts: Poppins for headings, Inter for normal text -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Poppins:wght@500;600;700&display=swap" rel="stylesheet">

<!-- all the styling is in this file -->
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/home.css">

<!-- Runs before the page is drawn, so the saved theme (dark / light)
     is applied immediately and the page does not flash. -->
<script>
    var savedTheme = localStorage.getItem("fc-theme") || "dark";
    document.documentElement.setAttribute("data-theme", savedTheme);
    document.documentElement.classList.add("js");
</script>
</head>

<body>

<!-- ===================== NAVBAR ===================== -->
<header class="navbar" id="navbar">
    <div class="brand">
        <span class="brand-icon">♨</span>
        <div>
            <h1>Foodies <span>Corner</span></h1>
            <small>Good Food. Good Mood.</small>
        </div>
    </div>

    <nav class="nav-links">
        <a class="active" href="home">Home</a>
        <a href="login.html">Sign In</a>
        <a href="register.html">Sign Up</a>
        <a href="<%=request.getContextPath()%>/cart.jsp">Cart</a>
        <a href="profile">Profile</a>

        <!-- Dark / Light switch button (the code is in js/home.js) -->
        <button type="button" class="theme-btn" id="themeBtn">☀ Light</button>
    </nav>
</header>


<!-- ===================== HERO ===================== -->
<section class="hero">

    <!-- left side: heading and search box -->
    <div class="hero-text">
        <h2>Delicious Food,<br><span>Delivered with Love</span> ♥</h2>
        <p>Explore the best restaurants near you!</p>

        <form class="search-box" onsubmit="return false">
            <input type="search" id="searchInput" placeholder="Search for restaurants..." aria-label="Search for restaurants">
            <button type="submit">Search</button>
        </form>
    </div>

    <!-- right side: big food photo + small clickable photos -->
    <div class="hero-photos">
        <div class="big-photo">
            <img id="heroImage" src="<%=request.getContextPath()%>/images/cheese burst pizza.jpg" alt="Cheese Burst Pizza">
            <div class="photo-caption"><span id="heroName">Cheese Burst Pizza</span><b id="heroPrice">₹349</b></div>
        </div>

        <div class="thumb-row">
            <!-- data-* attributes store the details that the JS reads on click -->
            <button type="button" class="thumb active" data-img="images/cheese burst pizza.jpg" data-name="Cheese Burst Pizza" data-price="₹349"><img src="<%=request.getContextPath()%>/images/cheese burst pizza.jpg" alt=""></button>
            <button type="button" class="thumb" data-img="images/masala dosa.jpg" data-name="Crispy Masala Dosa" data-price="₹129"><img src="<%=request.getContextPath()%>/images/masala dosa.jpg" alt=""></button>
            <button type="button" class="thumb" data-img="images/chicken biryani.jpg" data-name="Dum Chicken Biryani" data-price="₹329"><img src="<%=request.getContextPath()%>/images/chicken biryani.jpg" alt=""></button>
            <button type="button" class="thumb" data-img="images/chocolate brownie.jpg" data-name="Chocolate Brownie" data-price="₹99"><img src="<%=request.getContextPath()%>/images/chocolate brownie.jpg" alt=""></button>
            <button type="button" class="thumb" data-img="images/butter chicken naan.jpg" data-name="Butter Chicken &amp; Naan" data-price="₹349"><img src="<%=request.getContextPath()%>/images/butter chicken naan.jpg" alt=""></button>
            <button type="button" class="thumb" data-img="images/sushi platter.jpg" data-name="Sushi Platter" data-price="₹499"><img src="<%=request.getContextPath()%>/images/sushi platter.jpg" alt=""></button>
        </div>
    </div>
</section>


<!-- ===================== INFO STRIP ===================== -->
<section class="info-strip">
    <div class="info-strip-inner">
        <div class="info-item"><span class="info-icon">★</span><div><b><%=totalRestaurants%> restaurants</b><small>Handpicked near you</small></div></div>
        <div class="info-item"><span class="info-icon">✓</span><div><b>Quality checked</b><small>Fresh and hygienic</small></div></div>
        <div class="info-item"><span class="info-icon">₹</span><div><b>Easy payments</b><small>UPI, cards and cash</small></div></div>
        <div class="info-item"><span class="info-icon">➤</span><div><b>Fast delivery</b><small>Hot food at your door</small></div></div>
    </div>
</section>


<!-- ===================== CUISINE BUTTONS ===================== -->
<!-- data-cuisine is compared with the cuisine of every restaurant card -->
<div class="chip-row">
    <button type="button" class="chip active" data-cuisine="All">All</button>
    <button type="button" class="chip" data-cuisine="Italian">Italian</button>
    <button type="button" class="chip" data-cuisine="Chinese">Chinese</button>
    <button type="button" class="chip" data-cuisine="Indian">Indian</button>
    <button type="button" class="chip" data-cuisine="Mexican">Mexican</button>
    <button type="button" class="chip" data-cuisine="Continental">Continental</button>
    <button type="button" class="chip" data-cuisine="Fast Food">Fast Food</button>
    <button type="button" class="chip" data-cuisine="Desserts">Desserts</button>
    <button type="button" class="chip" data-cuisine="Beverages">Beverages</button>
</div>


<!-- ===================== OFFER BANNERS ===================== -->
<!-- Click a banner to open the offer popup (the code is in js/home.js) -->
<section class="offers">

    <div class="offer-card bg-offer-1" data-offer="0" tabindex="0">
        <img src="<%=request.getContextPath()%>/images/cheese burst pizza.jpg" alt="">
        <span class="offer-tag">LIVE OFFER</span>
        <h3>Flat 50% off</h3>
        <p>On pizzas, burgers &amp; more</p>
        <span class="offer-btn">See the deals</span>
        <span class="offer-price">from ₹75</span>
    </div>

    <div class="offer-card bg-offer-2" data-offer="1" tabindex="0">
        <img src="<%=request.getContextPath()%>/images/chicken biryani.jpg" alt="">
        <span class="offer-tag">FREE DELIVERY</span>
        <h3>Zero delivery fee</h3>
        <p>On orders above ₹299</p>
        <span class="offer-btn">Browse feasts</span>
        <span class="offer-price">above ₹299</span>
    </div>

    <div class="offer-card bg-offer-3" data-offer="2" tabindex="0">
        <img src="<%=request.getContextPath()%>/images/chocolate brownie.jpg" alt="">
        <span class="offer-tag">SWEET DEAL</span>
        <h3>Sweet tooth deals</h3>
        <p>Desserts &amp; shakes from ₹99</p>
        <span class="offer-btn">Treat yourself</span>
        <span class="offer-price">from ₹99</span>
    </div>

</section>


<!-- ===================== RESTAURANTS ===================== -->
<div class="section-heading"><h2>Explore Restaurants</h2></div>
<p class="subtitle">Find your favourite food from the best restaurants.</p>

<main class="restaurant-grid" id="restaurantGrid">

<%
    if (allRestaurants != null && !allRestaurants.isEmpty()) {

        for (Restaurant restaurant : allRestaurants) {
%>
    <!-- data-name and data-cuisine are used by the search box and cuisine buttons -->
    <article class="restaurant-card reveal"
             data-name="<%=restaurant.getName()%>"
             data-cuisine="<%=restaurant.getCuisineType()%>">

        <img class="logo-photo"
             src="<%=request.getContextPath() + "/" + restaurant.getImagePath()%>"
             alt="<%=restaurant.getName()%>">

        <div class="card-info">
            <h3><%=restaurant.getName()%></h3>

            <div class="meta-line">
                <span class="rating">★ <%=restaurant.getRating()%></span>
                <span class="eta">◷ <%=restaurant.getDeliveryTime()%> mins</span>
            </div>

            <p><b>Cuisine:</b> <%=restaurant.getCuisineType()%></p>
            <p><b>Address:</b> <%=restaurant.getAddress()%></p>
            <p class="description"><%=restaurant.getDescription()%></p>

            <!-- same as before: the restaurantID is sent to MenuServlet -->
            <a class="view-btn" href="menu?restaurantID=<%=restaurant.getRestaurantId()%>">View Menu ➜</a>
        </div>
    </article>
<%
        }
    }
%>

</main>

<!-- shown by the JS when no restaurant matches the search / cuisine -->
<p class="empty-message" id="emptyMessage">No restaurants found. Try another cuisine or search word.</p>


<!-- ===================== FOOTER ===================== -->
<footer class="footer" id="contact">
    <div class="footer-main">
        <div>
            <div class="footer-logo">♨ Foodies <span>Corner</span></div>
            <p class="tagline">Eat Happy...<br>Live Happy...</p>
        </div>
        <div>
            <h4>Quick Links</h4>
            <a href="home">Home</a>
            <a href="login.html">Sign In</a>
            <a href="register.html">Sign Up</a>
        </div>
        <div>
            <h4>Help</h4>
            <a href="#">FAQs</a>
            <a href="#">Terms &amp; Conditions</a>
            <a href="#">Privacy Policy</a>
        </div>
        <div>
            <h4>Contact Us</h4>
            <p>✉ support@foodiescorner.in</p>
            <p>☎ +91 98765 43210</p>
            <p>⌖ Bengaluru, India</p>
        </div>
    </div>
    <div class="copyright">© 2026 <b>Foodies Corner</b>. Designed and developed by <b>Suvetha</b>. All rights reserved.</div>
</footer>


<!-- ===================== OFFER POPUP ===================== -->
<!-- Empty on purpose. js/home.js fills it when a banner is clicked. -->
<div class="modal" id="offerModal">
    <div class="modal-box">
        <div class="modal-head" id="modalHead">
            <button type="button" class="modal-close" id="modalClose" aria-label="Close">×</button>
            <h3 id="modalTitle"></h3>
            <p id="modalText"></p>
            <span class="modal-code" id="modalCode"></span>
        </div>
        <div class="modal-items" id="modalItems"></div>
        <p class="modal-note">Sample prices for this showcase. Actual prices are on each restaurant menu.</p>
    </div>
</div>


<!-- The JSP knows the project name (context path); JS needs it to build image links -->
<script>
    var contextPath = "<%=request.getContextPath()%>";
</script>
<script src="<%=request.getContextPath()%>/js/home.js"></script>

</body>
</html>