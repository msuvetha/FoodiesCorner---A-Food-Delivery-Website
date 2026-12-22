
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.food.model.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.html");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<%-- Foodies Corner | Copyright (c) 2026 Suvetha. All rights reserved. | Designed and developed by Suvetha. --%>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>FoodiesCorner | My Profile</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            background: #fff4e7;
            min-height: 100vh;
            padding: 30px;
        }

        .profile-container {
            max-width: 550px;
            margin: 50px auto;
            background: white;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(57, 5, 11, 0.15);
        }

        h1 {
            text-align: center;
            color: #5b0712;
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            color: #765b50;
            margin-bottom: 30px;
        }

        .profile-item {
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 1px solid #eee0d7;
        }

        .profile-item label {
            display: block;
            color: #765b50;
            font-size: 13px;
            margin-bottom: 7px;
        }

        .profile-item p {
            color: #39050b;
            font-size: 16px;
            font-weight: bold;
        }

        .profile-btn {
            display: block;
            text-align: center;
            text-decoration: none;
            padding: 13px;
            background: #5b0712;
            color: white;
            border-radius: 6px;
            margin-top: 20px;
            font-weight: bold;
        }

        .profile-btn:hover {
            background: #f07819;
        }
    </style>
<!--fc-start--><meta name="author" content="Suvetha"><meta name="copyright" content="Foodies Corner - Suvetha. All rights reserved."><link rel="stylesheet" href="css/theme.css?v=20261212210454"><script defer src="js/theme.js?v=20261212210454"></script><!--fc-end-->
<script>try{if(localStorage.getItem("fc-theme")==="light")document.documentElement.setAttribute("data-theme","light")}catch(e){}</script>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/light.css">
<script defer src="${pageContext.request.contextPath}/js/mode.js"></script>
</head>

<body>

    <div class="profile-container">

        <h1>FoodiesCorner</h1>
        <p class="subtitle">My Profile Information</p>

        <div class="profile-item">
            <label>User ID</label>
            <p><%= user.getUserID() %></p>
        </div>

        <div class="profile-item">
            <label>Username</label>
            <p><%= user.getUsername() %></p>
        </div>

        <div class="profile-item">
            <label>Email ID</label>
            <p><%= user.getEmail() %></p>
        </div>

        <div class="profile-item">
            <label>Address</label>
            <p><%= user.getAddress() %></p>
        </div>

        <div class="profile-item">
            <label>Role</label>
            <p><%= user.getRole() %></p>
        </div>

        <div class="profile-item">
            <label>Created Date</label>
            <p><%= user.getCreated() %></p>
        </div>

		<a href="editProfile.jsp" class="profile-btn">Edit Profile</a>
        <a href="<%=request.getContextPath()%>/restaurant" class="profile-btn">Back to Restaurants</a>

    </div>

</body>
</html>
