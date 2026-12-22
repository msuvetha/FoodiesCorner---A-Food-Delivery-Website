
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String message = (String) session.getAttribute("orderMessage");
    Double total = (Double) session.getAttribute("orderTotal");

    if (message == null || total == null) {
        response.sendRedirect(request.getContextPath() + "/restaurant");
        return;
    }

    session.removeAttribute("orderMessage");
    session.removeAttribute("orderTotal");
%>

<!DOCTYPE html>
<html>
<head>
<%-- Foodies Corner | Copyright (c) 2026 Suvetha. All rights reserved. | Designed and developed by Suvetha. --%>
<meta charset="UTF-8">
<title>Order Successful - FoodiesCorner</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #fff8f0;
    display: flex;
    justify-content: center;
    align-items: center;
    min-height: 100vh;
    margin: 0;
}

.success-container {
    background: white;
    padding: 45px;
    text-align: center;
    border-radius: 12px;
    box-shadow: 0 3px 12px rgba(0,0,0,0.1);
    max-width: 450px;
}

.success-icon {
    font-size: 65px;
    color: green;
}

h1 {
    color: #800000;
}

p {
    font-size: 17px;
    color: #555;
}

.amount {
    font-size: 22px;
    font-weight: bold;
    color: #800000;
}

.home-btn {
    display: inline-block;
    margin-top: 20px;
    padding: 12px 25px;
    background: #800000;
    color: white;
    text-decoration: none;
    border-radius: 6px;
}
</style>
<!--fc-start--><meta name="author" content="Suvetha"><meta name="copyright" content="Foodies Corner - Suvetha. All rights reserved."><link rel="stylesheet" href="css/theme.css?v=20261212210454"><script defer src="js/theme.js?v=20261212210454"></script><!--fc-end-->
<script>try{if(localStorage.getItem("fc-theme")==="light")document.documentElement.setAttribute("data-theme","light")}catch(e){}</script>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/light.css">
<script defer src="${pageContext.request.contextPath}/js/mode.js"></script>
</head>

<body>

<div class="success-container">

    <div class="success-icon">✓</div>

    <h1>Order Placed Successfully!</h1>

    <p><%=message%></p>

    <p>Your order total:</p>

    <div class="amount">₹<%=total%></div>

    <a href="<%=request.getContextPath()%>/restaurant"
       class="home-btn">Continue Shopping</a>

</div>

</body>
</html>
