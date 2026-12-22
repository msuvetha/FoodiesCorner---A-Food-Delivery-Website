<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<%-- Foodies Corner | Copyright (c) 2026 Suvetha. All rights reserved. | Designed and developed by Suvetha. --%>
<meta charset="UTF-8">
<title>Order Confirmation - FoodiesCorner</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #fff8f0;
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
    }

    .confirmation-container {
        background-color: white;
        width: 420px;
        padding: 40px;
        text-align: center;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
    }

    .success-icon {
        width: 75px;
        height: 75px;
        line-height: 75px;
        margin: 0 auto 20px;
        border-radius: 50%;
        background-color: #e8f5e9;
        color: green;
        font-size: 45px;
        font-weight: bold;
    }

    h1 {
        color: #800000;
        margin-bottom: 15px;
    }

    p {
        color: #555;
        font-size: 16px;
        line-height: 1.6;
    }

    .order-message {
        color: #228b22;
        font-weight: bold;
        font-size: 18px;
    }

    .home-btn {
        display: inline-block;
        margin-top: 25px;
        padding: 12px 25px;
        background-color: #800000;
        color: white;
        text-decoration: none;
        border-radius: 6px;
        font-weight: bold;
    }

    .home-btn:hover {
        background-color: #600000;
    }
</style>
<!--fc-start--><meta name="author" content="Suvetha"><meta name="copyright" content="Foodies Corner - Suvetha. All rights reserved."><link rel="stylesheet" href="css/theme.css?v=20261212210454"><script defer src="js/theme.js?v=20261212210454"></script><!--fc-end-->
<script>try{if(localStorage.getItem("fc-theme")==="light")document.documentElement.setAttribute("data-theme","light")}catch(e){}</script>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/light.css">
<script defer src="${pageContext.request.contextPath}/js/mode.js"></script>
</head>

<body>

    <div class="confirmation-container">

        <div class="success-icon">✓</div>

        <h1>Order Placed Successfully!</h1>

        <p class="order-message">
            Thank you for ordering with FoodiesCorner!
        </p>

        <p>
            Your order has been received successfully.
            We are preparing your delicious food.
        </p>

        <p>
            You can check your order status in your Order History.
        </p>

      <a href="<%=request.getContextPath()%>/restaurant" class="home-btn">
            Continue Shopping
        </a>

    </div>

</body>
</html>
