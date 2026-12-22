
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.Map" %>
<%@ page import="com.food.model.Cart" %>
<%@ page import="com.food.model.CartItem" %>
<%@ page import="com.food.model.Restaurant" %>
<%@ page import="com.food.DAOImpl.RestaurantDAOImpl" %>

<%
    Cart cart = (Cart) session.getAttribute("cart");

    if (cart == null || cart.getItems().isEmpty()) {
        response.sendRedirect(request.getContextPath() + "/cart.jsp");
        return;
    }

    // Get Restaurant ID from session
    Object restaurantIdObject = session.getAttribute("lastRestaurantID");

    if (restaurantIdObject == null) {
        restaurantIdObject = session.getAttribute("restaurantID");
    }

    Restaurant restaurant = null;

    if (restaurantIdObject != null) {
        int restaurantID = Integer.parseInt(restaurantIdObject.toString());

        RestaurantDAOImpl restaurantDAO = new RestaurantDAOImpl();
        restaurant = restaurantDAO.getRestaurant(restaurantID);
    }

    // Calculate item total

    double itemsTotal = 0;

    double deliveryCharge = 30;

    double platformFee = 10;

    double gst = 0;

    if (cart != null && !cart.getItems().isEmpty()) {

        for (CartItem item : cart.getItems().values()) {

            itemsTotal = itemsTotal + item.getTotalPrice();

        }

    }

    gst = itemsTotal * 0.05;

    double grandTotal = itemsTotal + deliveryCharge + platformFee + gst;
    session.setAttribute("grandTotal", grandTotal);
%>

<!DOCTYPE html>
<html lang="en">

<head>
<%-- Foodies Corner | Copyright (c) 2026 Suvetha. All rights reserved. | Designed and developed by Suvetha. --%>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>FoodiesCorner | Checkout</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Arial, sans-serif;
}

body {
    background-color: #fffaf0;
    color: #333;
}

/* Navbar */

.navbar {
    background-color: #5b1822;
    color: white;
    padding: 18px 7%;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo {
    font-size: 25px;
    font-weight: bold;
    color: #f4c542;
}

.navbar a {
    color: white;
    text-decoration: none;
    margin-left: 25px;
    font-size: 15px;
}

.navbar a:hover {
    color: #f4c542;
}

/* Page Heading */

.page-heading {
    text-align: center;
    padding: 30px 15px 20px;
}

.page-heading h1 {
    color: #5b1822;
    margin-bottom: 8px;
}

.page-heading p {
    color: #777;
}

/* Back to Cart */

.back-container {
    width: 90%;
    max-width: 1200px;
    margin: 0 auto 15px;
}

.back-btn {
    display: inline-block;
    background-color: white;
    color: #5b1822;
    border: 1px solid #5b1822;
    padding: 10px 18px;
    border-radius: 6px;
    text-decoration: none;
    font-weight: bold;
}

.back-btn:hover {
    background-color: #5b1822;
    color: white;
}

/* Checkout Container */

.checkout-container {
    width: 90%;
    max-width: 1200px;
    margin: 20px auto 50px;
    display: grid;
    grid-template-columns: 1.2fr 1fr;
    gap: 25px;
    align-items: start;
}

/* Cards */

.checkout-card {
    background-color: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.10);
}

.checkout-card h2 {
    color: #5b1822;
    margin-bottom: 22px;
    border-bottom: 2px solid #f4c542;
    padding-bottom: 12px;
}

/* Section Heading */

.section-heading {
    display: flex;
    align-items: center;
    gap: 10px;
    margin: 25px 0 18px;
}

.section-number {
    background-color: #f4c542;
    color: #5b1822;
    width: 28px;
    height: 28px;
    border-radius: 50%;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    font-weight: bold;
}

.section-heading h3 {
    color: #5b1822;
    font-size: 18px;
}

/* Form */

.form-group {
    margin-bottom: 18px;
}

.form-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 15px;
}

.form-group label {
    display: block;
    font-weight: bold;
    margin-bottom: 8px;
    color: #444;
    font-size: 14px;
}

.required {
    color: #c0392b;
}

.form-group input,
.form-group textarea,
.form-group select {
    width: 100%;
    padding: 12px;
    border: 1px solid #ccc;
    border-radius: 6px;
    font-size: 14px;
    outline: none;
}

.form-group input:focus,
.form-group textarea:focus,
.form-group select:focus {
    border-color: #8b2635;
}

.form-group textarea {
    resize: vertical;
    min-height: 90px;
}

/* Address Type */

.address-tags {
    display: flex;
    flex-wrap: wrap;
    gap: 12px;
    margin-top: 8px;
    margin-bottom: 25px;
}

.tag-option input {
    display: none;
}

.tag-label {
    display: inline-block;
    padding: 10px 17px;
    background-color: #fffaf0;
    border: 1px solid #ddd;
    border-radius: 7px;
    cursor: pointer;
    font-size: 14px;
    font-weight: bold;
    color: #555;
}

.tag-option input:checked + .tag-label {
    background-color: #5b1822;
    color: white;
    border-color: #5b1822;
}

/* Payment Methods */

.payment-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 12px;
}

.payment-option input {
    display: none;
}

.payment-card {
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 15px 12px;
    border: 1px solid #ddd;
    border-radius: 8px;
    background-color: #fffaf0;
    cursor: pointer;
    height: 100%;
    transition: 0.2s;
}

.payment-option input:checked + .payment-card {
    border: 2px solid #5b1822;
    background-color: #fff3e0;
}

.pay-icon {
    font-size: 23px;
}

.pay-info h4 {
    color: #5b1822;
    font-size: 14px;
    margin-bottom: 4px;
}

.pay-info p {
    color: #777;
    font-size: 11px;
    line-height: 1.4;
}

/* Restaurant Information */

.restaurant-info {
    background-color: #fff7e2;
    border-left: 4px solid #f4c542;
    padding: 16px;
    border-radius: 6px;
    margin-bottom: 25px;
}

.restaurant-info h3 {
    color: #5b1822;
    margin-bottom: 12px;
}

.restaurant-info p {
    margin-bottom: 9px;
    line-height: 1.5;
    font-size: 14px;
}

/* Cart Items */

.cart-section h3 {
    color: #5b1822;
    margin-bottom: 15px;
}

.cart-item {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 13px 0;
    border-bottom: 1px solid #eee;
    gap: 10px;
}

.item-left {
    display: flex;
    align-items: flex-start;
    gap: 10px;
}

.food-type-icon {
    width: 16px;
    height: 16px;
    border: 1.5px solid #2ecc71;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    margin-top: 3px;
    border-radius: 3px;
    flex-shrink: 0;
}

.food-type-icon::after {
    content: '';
    width: 8px;
    height: 8px;
    background-color: #2ecc71;
    border-radius: 50%;
}

.item-name {
    font-weight: bold;
    color: #333;
}

.item-details {
    color: #777;
    font-size: 13px;
    margin-top: 5px;
}

.item-price {
    font-weight: bold;
    color: #5b1822;
    white-space: nowrap;
}

/* Bill Details */

.bill-section {
    margin-top: 25px;
}

.bill-section h3 {
    color: #5b1822;
    margin-bottom: 15px;
}

.bill-row {
    display: flex;
    justify-content: space-between;
    margin-bottom: 13px;
    color: #555;
    font-size: 14px;
}

.bill-total {
    border-top: 2px solid #f4c542;
    padding-top: 15px;
    margin-top: 15px;
    font-size: 19px;
    font-weight: bold;
    color: #5b1822;
}

/* Delivery Estimate */

.delivery-estimate {
    display: flex;
    align-items: center;
    gap: 12px;
    background-color: #fff7e2;
    border: 1px solid #f4df9b;
    border-radius: 8px;
    padding: 14px;
    margin-top: 22px;
}

.delivery-icon {
    font-size: 25px;
}

.delivery-estimate h4 {
    color: #5b1822;
    font-size: 14px;
    margin-bottom: 4px;
}

.delivery-estimate p {
    color: #777;
    font-size: 13px;
}

/* Secure Message */

.secure-message {
    background-color: #f1f8f1;
    color: #27632c;
    border: 1px solid #c9e6ca;
    padding: 12px;
    border-radius: 6px;
    margin-top: 20px;
    text-align: center;
    font-size: 13px;
}

/* Buttons */

.place-order-btn {
    display: block;
    width: 100%;
    background-color: #5b1822;
    color: white;
    padding: 15px;
    border: none;
    border-radius: 7px;
    font-size: 17px;
    font-weight: bold;
    cursor: pointer;
    margin-top: 20px;
}

.place-order-btn:hover {
    background-color: #7b2532;
}

.back-cart-btn {
    display: block;
    width: 100%;
    background-color: #f4c542;
    color: #5b1822;
    padding: 13px;
    border-radius: 7px;
    text-align: center;
    text-decoration: none;
    font-weight: bold;
    margin-top: 12px;
}

.back-cart-btn:hover {
    background-color: #e5b52d;
}

/* Footer */

footer {
    background-color: #5b1822;
    color: white;
    text-align: center;
    padding: 18px;
    margin-top: 30px;
}

/* Responsive */

@media (max-width: 768px) {

    .checkout-container {
        grid-template-columns: 1fr;
    }

    .navbar {
        flex-direction: column;
        gap: 15px;
    }

    .navbar a {
        margin: 0 8px;
    }

    .form-row {
        grid-template-columns: 1fr;
        gap: 0;
    }
}

@media (max-width: 450px) {

    .payment-grid {
        grid-template-columns: 1fr;
    }

    .checkout-card {
        padding: 18px;
    }
}

</style>

<!--fc-start--><meta name="author" content="Suvetha"><meta name="copyright" content="Foodies Corner - Suvetha. All rights reserved."><link rel="stylesheet" href="css/theme.css?v=20261212210454"><script defer src="js/theme.js?v=20261212210454"></script><!--fc-end-->
<script>try{if(localStorage.getItem("fc-theme")==="light")document.documentElement.setAttribute("data-theme","light")}catch(e){}</script>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/light.css">
<script defer src="${pageContext.request.contextPath}/js/mode.js"></script>
<script defer src="js/eta.js"></script>
</head>

<body>

<!-- Navbar -->

<nav class="navbar">

    <div class="logo">FoodiesCorner</div>

    <div>
        <a href="<%=request.getContextPath()%>/index.html">Home</a>
        <a href="<%=request.getContextPath()%>/restaurant">Restaurants</a>
        <a href="<%=request.getContextPath()%>/cart.jsp">Cart</a>
        <a href="<%=request.getContextPath()%>/profile.jsp">Profile</a>
    </div>

</nav>


<!-- Page Heading -->

<div class="page-heading">

    <h1>Checkout</h1>

    <p>Enter your delivery details and complete your order.</p>

</div>


<!-- Back to Cart -->

<div class="back-container">

    <a href="<%=request.getContextPath()%>/cart.jsp"
       class="back-btn">
        &#8592; Back to Cart
    </a>

</div>


<!-- Checkout Form -->

<form action="<%=request.getContextPath()%>/checkout"
      method="post">
<div class="checkout-container">


    <!-- LEFT SIDE: Delivery and Payment -->

    <div class="checkout-card">

        <div class="section-heading">
            <span class="section-number">1</span>
            <h3>Delivery Information</h3>
        </div>


        <div class="form-row">

            <div class="form-group">

                <label for="customerName">
                    Full Name <span class="required">*</span>
                </label>

                <input type="text"
                       id="customerName"
                       name="customerName"
                       placeholder="Enter your full name"
                       required>

            </div>

            <div class="form-group">

                <label for="phone">
                    Phone Number <span class="required">*</span>
                </label>

                <input type="tel"
                       id="phone"
                       name="phone"
                       pattern="[0-9]{10}"
                       maxlength="10"
                       placeholder="Enter 10-digit phone number"
                       required>

            </div>

        </div>


        <div class="form-group">

            <label for="email">Email Address</label>

            <input type="email"
                   id="email"
                   name="email"
                   placeholder="Enter your email address">

        </div>


        <div class="form-group">

            <label for="address">
                Complete Address <span class="required">*</span>
            </label>

            <textarea id="address"
                      name="address"
                      placeholder="House number, building name, street and area"
                      required></textarea>

        </div>


        <div class="form-row">

            <div class="form-group">

                <label for="city">
                    City <span class="required">*</span>
                </label>

                <input type="text"
                       id="city"
                       name="city"
                       placeholder="Enter your city"
                       required>

            </div>

            <div class="form-group">

                <label for="pincode">
                    Pincode <span class="required">*</span>
                </label>

                <input type="text"
                       id="pincode"
                       name="pincode"
                       pattern="[0-9]{6}"
                       maxlength="6"
                       placeholder="6-digit pincode"
                       required>

            </div>

        </div>


        <!-- Address Type -->

        <div class="form-group">

            <label>Save Address As</label>

            <div class="address-tags">

                <label class="tag-option">

                    <input type="radio"
                           name="addressType"
                           value="Home"
                           checked>

                    <span class="tag-label">&#127968; Home</span>

                </label>


                <label class="tag-option">

                    <input type="radio"
                           name="addressType"
                           value="Work">

                    <span class="tag-label">&#128188; Work</span>

                </label>


                <label class="tag-option">

                    <input type="radio"
                           name="addressType"
                           value="Other">

                    <span class="tag-label">&#128205; Other</span>

                </label>

            </div>

        </div>


        <!-- Payment Method -->

        <div class="section-heading">

            <span class="section-number">2</span>

            <h3>Payment Method</h3>

        </div>


        <div class="payment-grid">

            <label class="payment-option">

                <input type="radio"
                       name="paymentMethod"
                       value="UPI"
                       checked>

                <div class="payment-card">

                    <span class="pay-icon">&#128241;</span>

                    <div class="pay-info">

                        <h4>UPI Payment</h4>

                        <p>Google Pay, PhonePe, Paytm</p>

                    </div>

                </div>

            </label>


            <label class="payment-option">

                <input type="radio"
                       name="paymentMethod"
                       value="CARD">

                <div class="payment-card">

                    <span class="pay-icon">&#128179;</span>

                    <div class="pay-info">

                        <h4>Card Payment</h4>

                        <p>Credit or Debit Card</p>

                    </div>

                </div>

            </label>


            <label class="payment-option">

                <input type="radio"
                       name="paymentMethod"
                       value="COD">

                <div class="payment-card">

                    <span class="pay-icon">&#128181;</span>

                    <div class="pay-info">

                        <h4>Cash on Delivery</h4>

                        <p>Pay when your food arrives</p>

                    </div>

                </div>

            </label>


            <label class="payment-option">

                <input type="radio"
                       name="paymentMethod"
                       value="NET_BANKING">

                <div class="payment-card">

                    <span class="pay-icon">&#127974;</span>

                    <div class="pay-info">

                        <h4>Net Banking</h4>

                        <p>Pay using your bank account</p>

                    </div>

                </div>

            </label>

        </div>

    </div>


    <!-- RIGHT SIDE: Order Summary -->

    <div class="checkout-card">

        <h2>Order Summary</h2>


        <!-- Restaurant Information -->

        <div class="restaurant-info">

            <h3>Restaurant Details</h3>

            <p>
                <strong>Restaurant Name:</strong>

                <%= restaurant != null ? restaurant.getName() : "Not Available" %>
            </p>

            <p>
                <strong>Restaurant Address:</strong>

                <%= restaurant != null ? restaurant.getAddress() : "Not Available" %>
            </p>

            <p>
                <strong>Estimated Delivery Time:</strong>

                <%= restaurant != null ? restaurant.getDeliveryTime() : "Not Available" %>
            </p>

        </div>


        <!-- Dynamic Cart Items -->

        <div class="cart-section">

            <h3>Your Items</h3>

            <%
                for (CartItem item : cart.getItems().values()) {
            %>

            <div class="cart-item">

                <div class="item-left">

                    <span class="food-type-icon"></span>

                    <div>

                        <div class="item-name">
                            <%= item.getName() %>
                        </div>

                        <div class="item-details">
                            Quantity: <%= item.getQuantity() %>
                        </div>

                    </div>

                </div>

                <div class="item-price">
                    &#8377;<%= String.format("%.2f", item.getTotalPrice()) %>
                </div>

            </div>

            <%
                }
            %>

        </div>


        <!-- Bill Details -->

        <div class="bill-section">

            <h3>Bill Details</h3>


            <div class="bill-row">

                <span>Item Total</span>

                <span>
                    &#8377;<%= String.format("%.2f", itemsTotal) %>
                </span>

            </div>


            <div class="bill-row">

                <span>Delivery Charges</span>

                <span>
                    &#8377;<%= String.format("%.2f", deliveryCharge) %>
                </span>

            </div>


            <div class="bill-row">

                <span>Platform Fee</span>

                <span>
                    &#8377;<%= String.format("%.2f", platformFee) %>
                </span>

            </div>


            <div class="bill-row">

                <span>GST (5%)</span>

                <span>
                    &#8377;<%= String.format("%.2f", gst) %>
                </span>

            </div>


            <div class="bill-row bill-total">

                <span>Grand Total</span>

                <span>
                    &#8377;<%= String.format("%.2f", grandTotal) %>
                </span>

            </div>

        </div>


        <!-- Delivery Estimate -->

        <div class="delivery-estimate">

            <span class="delivery-icon">&#128666;</span>

            <div>

                <h4>Estimated Delivery Time</h4>

                <p>
                    Your order will be delivered in approximately
                    <%= restaurant != null ? restaurant.getDeliveryTime() : "30-40" %>
                    minutes.
                </p>

            </div>

        </div>


        <!-- Hidden Total -->

        <input type="hidden"
               name="totalAmount"
               value="<%= grandTotal %>">


        <!-- Secure Message -->

        <div class="secure-message">

            &#128274; Secure Checkout - Your order details are protected.

        </div>


        <!-- Place Order -->

        <button type="submit" class="place-order-btn">

            Place Order - &#8377;<%= String.format("%.2f", grandTotal) %>

        </button>


        <!-- Back to Cart -->

        <a href="<%=request.getContextPath()%>/cart.jsp"
           class="back-cart-btn">

            Back to Cart

        </a>

    </div>

</div>

</form>


<!-- Footer -->

<footer>

    <p>© 2026 FoodiesCorner. All Rights Reserved.</p>

</footer>

</body>
</html>
```