
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List, com.food.model.Menu, com.food.model.Restaurant" %>

<%
    Restaurant restaurant =(Restaurant) request.getAttribute("restaurant");

    List<Menu> allMenusByRestaurant =(List<Menu>) request.getAttribute("allMenusByRestaurant");
%>

<!DOCTYPE html>
<html lang="en">

<head>
<%-- Foodies Corner | Copyright (c) 2026 Suvetha. All rights reserved. | Designed and developed by Suvetha. --%>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>FoodiesCorner | Restaurant Menu</title>

<style>
* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

:root {
    --maroon: #5b0712;
    --deep: #39050b;
    --gold: #ffb51b;
    --cream: #fff4e7;
    --orange: #f07819;
    --ink: #2c1715;
}

body {
    font-family: Arial, Helvetica, sans-serif;
    background: var(--cream);
    color: var(--ink);
}

/* NAVBAR */
.navbar {
    background: var(--maroon);
    color: white;
    padding: 18px 6%;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo {
    font-size: 25px;
    font-weight: bold;
    color: var(--gold);
}

.navbar a {
    color: white;
    text-decoration: none;
    font-size: 14px;
    font-weight: bold;
}

.navbar a:hover {
    color: var(--gold);
}

/* PAGE HEADING */
.menu-heading {
    text-align: center;
    padding: 35px 15px 25px;
}

.menu-heading h1 {
    color: var(--maroon);
    font-size: 32px;
    margin-bottom: 10px;
}

.menu-heading p {
    color: #765b50;
    font-size: 14px;
}

/* MENU GRID */
.menu-container {
    width: 90%;
    max-width: 1300px;
    margin: 10px auto 50px;
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 22px;
}

/* FOOD CARD */
.menu-card {
    background: white;
    border-radius: 13px;
    overflow: hidden;
    box-shadow: 0 4px 14px rgba(57, 5, 11, 0.12);
    transition: transform 0.25s, box-shadow 0.25s;
}

.menu-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 20px rgba(57, 5, 11, 0.2);
}

.food-photo {
    width: 100%;
    height: 185px;
    object-fit: cover;
    display: block;
}

.card-info {
    padding: 15px;
}

.card-info h3 {
    color: var(--maroon);
    font-size: 18px;
    margin-bottom: 9px;
}

.price-rating {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 10px;
}

.price {
    color: var(--orange);
    font-size: 19px;
    font-weight: bold;
}

.rating {
    color: #d68a00;
    font-size: 14px;
    font-weight: bold;
}

.description {
    color: #705d55;
    font-size: 13px;
    line-height: 1.6;
    min-height: 42px;
}

.order-btn {
    display: block;
    text-align: center;
    background: var(--maroon);
    color: white;
    text-decoration: none;
    padding: 10px;
    margin-top: 13px;
    border-radius: 7px;
    font-size: 13px;
    font-weight: bold;
}

.order-btn:hover {
    background: var(--orange);
}

.order-btn {
    width: 100%;
    border: none;
    cursor: pointer;
    font-family: Arial, Helvetica, sans-serif;
}

/* FOOTER */
footer {
    background: var(--deep);
    color: white;
    text-align: center;
    padding: 20px;
    font-size: 13px;
}

/* RESPONSIVE */
@media (max-width: 1000px) {
    .menu-container {
        grid-template-columns: repeat(3, minmax(0, 1fr));
    }
}

@media (max-width: 700px) {
    .menu-container {
        grid-template-columns: repeat(2, minmax(0, 1fr));
    }
}

@media (max-width: 450px) {
    .menu-container {
        grid-template-columns: 1fr;
    }
}
</style>

<!--fc-start--><meta name="author" content="Suvetha"><meta name="copyright" content="Foodies Corner - Suvetha. All rights reserved."><link rel="stylesheet" href="css/theme.css?v=20261212210454"><script defer src="js/theme.js?v=20261212210454"></script><!--fc-end-->
<script>try{if(localStorage.getItem("fc-theme")==="light")document.documentElement.setAttribute("data-theme","light")}catch(e){}</script>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/light.css">
<script defer src="${pageContext.request.contextPath}/js/mode.js"></script>
</head>

<body>

<!-- NAVBAR -->
<header class="navbar">

    <div class="logo">FoodiesCorner</div>

    <a href="<%=request.getContextPath()%>/cart.jsp">
        🛒 Cart
    </a>

    <a href="<%=request.getContextPath()%>/restaurant">
        ← Back to Restaurants
    </a>

</header>


<!-- RESTAURANT HEADING -->
<section class="menu-heading">

    <h1>
        <%= restaurant != null ? restaurant.getName() : "Restaurant Menu" %>
    </h1>

    <p>Explore our delicious menu and choose your favourite food!</p>

</section>


<!-- MENU CARDS -->
<section class="menu-container">

<%
    

        for (Menu menu : allMenusByRestaurant) {
%>

    <article class="menu-card">

        <img class="food-photo" src="<%=request.getContextPath() + "/" + menu.getImagePath()%>" alt="<%=menu.getName()%>">

        <div class="card-info">

            <h3><%=menu.getName()%></h3>

            <div class="price-rating">

                <span class="price">
                    ₹<%=menu.getPrice()%>
                </span>

                <span class="rating">
                    ★ <%=menu.getRating()%>
                </span>

            </div>

            <p class="description"><%=menu.getDescription()%></p>


<!-- Add to Cart button -->
<form action="<%=request.getContextPath()%>/cartServlet" method="post">

    <input type="hidden" name="menuID"
           value="<%=menu.getMenuID()%>">

    <input type="hidden" name="restaurantID"
           value="<%=menu.getRestaurantID()%>">

    <input type="hidden" name="quantity" value="1">

    <input type="hidden" name="action" value="add">

    <button type="submit" class="order-btn">
        Add to Cart
    </button>

</form>



        </div>

    </article>

<%
        }

%>

   

</section>


<!-- FOOTER -->
<footer>
    © 2026 FoodiesCorner | Delicious Food, Delivered With Love
</footer>

</body>
</html>
