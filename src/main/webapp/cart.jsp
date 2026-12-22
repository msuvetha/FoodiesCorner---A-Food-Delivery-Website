
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.LinkedHashMap" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>

<%@ page import="com.food.model.Cart" %>
<%@ page import="com.food.model.CartItem" %>
<%@ page import="com.food.model.Restaurant" %>

<%@ page import="com.food.DAOImpl.RestaurantDAOImpl" %>

<%
    Cart cart = (Cart) session.getAttribute("cart");

    Integer restaurantID = (Integer) session.getAttribute("restaurantID");

    double grandTotal = 0;

    // Group cart items according to restaurant ID

    Map<Integer, List<CartItem>> groupedItems =
            new LinkedHashMap<Integer, List<CartItem>>();

    RestaurantDAOImpl restaurantDAOImpl = new RestaurantDAOImpl();

    if (cart != null) {

        for (CartItem item : cart.getItems().values()) {

            int restID = item.getRestaurantID();

            if (!groupedItems.containsKey(restID)) {

                List<CartItem> itemList = new ArrayList<CartItem>();

                groupedItems.put(restID, itemList);

            }

            groupedItems.get(restID).add(item);

        }

    }
%>

<!DOCTYPE html>
<html>

<head>
<%-- Foodies Corner | Copyright (c) 2026 Suvetha. All rights reserved. | Designed and developed by Suvetha. --%>

<meta charset="UTF-8">

<title>My Cart - FoodiesCorner</title>

<style>

* {
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #fff8f0;
    margin: 0;
    padding: 30px;
}

h1 {
    text-align: center;
    color: #800000;
}

.cart-container {
    max-width: 950px;
    margin: 30px auto;
}

.restaurant-group {
    background: #fff;
    padding: 20px;
    margin-bottom: 25px;
    border-radius: 12px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}

.restaurant-heading {
    color: #800000;
    font-size: 22px;
    border-bottom: 2px solid #d4af37;
    padding-bottom: 12px;
    margin-top: 0;
    margin-bottom: 20px;
}

.cart-item {
    display: flex;
    align-items: center;
    gap: 20px;
    padding: 18px 0;
    border-bottom: 1px solid #eee;
}

.cart-item:last-child {
    border-bottom: none;
}

.cart-item img {
    width: 110px;
    height: 100px;
    object-fit: cover;
    border-radius: 8px;
}

.item-details {
    flex: 1;
}

.item-details h3 {
    color: #800000;
    margin-top: 0;
}

.item-details p {
    margin: 7px 0;
}

.quantity-form {
    display: flex;
    align-items: center;
    gap: 12px;
}

button {
    cursor: pointer;
    border: none;
    padding: 9px 14px;
    border-radius: 5px;
}

.quantity-btn {
    background: #800000;
    color: white;
}

.remove-btn {
    background: #dc3545;
    color: white;
}

.total {
    text-align: right;
    font-size: 23px;
    font-weight: bold;
    color: #800000;
    margin-top: 25px;
    padding: 20px;
    background: white;
    border-radius: 8px;
}

.cart-actions {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-top: 25px;
    gap: 12px;
    flex-wrap: wrap;
}

.action-btn {
    display: inline-block;
    padding: 12px 20px;
    background: #800000;
    color: white;
    text-decoration: none;
    border-radius: 6px;
    border: none;
    font-size: 15px;
}

.action-btn:hover {
    background: #a00000;
}

.empty-cart {
    text-align: center;
    margin-top: 80px;
}

@media(max-width: 650px) {

    .cart-item {
        flex-wrap: wrap;
    }

    .cart-actions {
        flex-direction: column;
        align-items: stretch;
    }

    .cart-actions > * {
        text-align: center;
    }

}

</style>

<!--fc-start--><meta name="author" content="Suvetha"><meta name="copyright" content="Foodies Corner - Suvetha. All rights reserved."><link rel="stylesheet" href="css/theme.css?v=20261212210454"><script defer src="js/theme.js?v=20261212210454"></script><!--fc-end-->
<script>try{if(localStorage.getItem("fc-theme")==="light")document.documentElement.setAttribute("data-theme","light")}catch(e){}</script>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/light.css">
<script defer src="${pageContext.request.contextPath}/js/mode.js"></script>
</head>

<body>

<h1>My Cart</h1>

<div class="cart-container">

<%
    if (cart == null || cart.getItems().isEmpty()) {
%>

    <div class="empty-cart">

        <h2>Your cart is empty!</h2>

        <p>Add some delicious food to get started.</p>

        <a href="restaurant" class="action-btn">
            Browse Restaurants
        </a>

    </div>

<%
    } else {

        // Display each restaurant group

        for (Map.Entry<Integer, List<CartItem>> entry : groupedItems.entrySet()) {

            int currentRestaurantID = entry.getKey();

            Restaurant restaurant =
                    restaurantDAOImpl.getRestaurant(currentRestaurantID);

            List<CartItem> restaurantItems = entry.getValue();
%>

    <div class="restaurant-group">

        <h2 class="restaurant-heading">

            <%
                if (restaurant != null) {
            %>

                <%= restaurant.getName() %>

            <%
                } else {
            %>

                Restaurant ID: <%= currentRestaurantID %>

            <%
                }
            %>

        </h2>

        <%
            // Display all items belonging to this restaurant

            for (CartItem item : restaurantItems) {

                double itemTotal = item.getTotalPrice();

                grandTotal = grandTotal + itemTotal;
        %>

        <div class="cart-item">

            <img src="<%= item.getImagePath() %>"
                 alt="<%= item.getName() %>">

            <div class="item-details">

                <h3><%= item.getName() %></h3>

                <p>Price: ₹<%= item.getPrice() %></p>

                <p>Subtotal: ₹<%= itemTotal %></p>

            </div>

            <!-- Quantity Update -->

            <form action="cartServlet"
                  method="post"
                  class="quantity-form">

                <input type="hidden"
                       name="menuID"
                       value="<%= item.getMenuID() %>">

                <input type="hidden"
                       name="action"
                       value="update">

                <button type="submit"
                        name="quantity"
                        value="<%= item.getQuantity() - 1 %>"
                        class="quantity-btn">
                    -
                </button>

                <span><%= item.getQuantity() %></span>

                <button type="submit"
                        name="quantity"
                        value="<%= item.getQuantity() + 1 %>"
                        class="quantity-btn">
                    +
                </button>

            </form>

            <!-- Remove Item -->

            <form action="cartServlet"
                  method="post">

                <input type="hidden"
                       name="menuID"
                       value="<%= item.getMenuID() %>">

                <input type="hidden"
                       name="action"
                       value="delete">

                <button type="submit" class="remove-btn">
                    Remove
                </button>

            </form>

        </div>

        <%
            }
        %>

    </div>

<%
        }
%>

    <!-- Grand Total -->

    <div class="total">

        Grand Total: ₹<%= grandTotal %>

    </div>

    <%
        // Get restaurant ID for Add More Items

        int restID = 0;

        if (restaurantID != null) {

            restID = restaurantID;

        } else {

            for (Integer id : groupedItems.keySet()) {

                restID = id;

                break;

            }

        }
    %>

    <!-- Cart Actions -->

    <div class="cart-actions">

        <a class="action-btn"
           href="menu?restaurantID=<%= restID %>">
            Add More Items
        </a>

        <a class="action-btn" href="restaurant">
            Restaurants
        </a>

        <a class="action-btn" href="checkout.jsp">
            Proceed to Checkout
        </a>

    </div>

<%
    }
%>

</div>

</body>

</html>
