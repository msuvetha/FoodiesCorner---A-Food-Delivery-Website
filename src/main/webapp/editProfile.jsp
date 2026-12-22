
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

    <title>FoodiesCorner | Edit Profile</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            background: #fff4e7;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 25px;
        }

        .edit-container {
            width: 100%;
            max-width: 450px;
            background: white;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(57, 5, 11, 0.15);
        }

        h1 {
            text-align: center;
            color: #5b0712;
            margin-bottom: 8px;
        }

        .subtitle {
            text-align: center;
            color: #765b50;
            font-size: 14px;
            margin-bottom: 25px;
        }

        .form-group {
            margin-bottom: 17px;
        }

        label {
            display: block;
            color: #39050b;
            font-weight: bold;
            font-size: 14px;
            margin-bottom: 7px;
        }

        input, textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #d8c7bd;
            border-radius: 6px;
            font-size: 14px;
            outline: none;
        }

        input:focus, textarea:focus {
            border-color: #5b0712;
        }

        textarea {
            resize: vertical;
            min-height: 75px;
        }

        .update-btn {
            width: 100%;
            padding: 13px;
            background: #5b0712;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        .update-btn:hover {
            background: #f07819;
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 18px;
            color: #5b0712;
            text-decoration: none;
            font-weight: bold;
        }
    </style>
<!--fc-start--><meta name="author" content="Suvetha"><meta name="copyright" content="Foodies Corner - Suvetha. All rights reserved."><link rel="stylesheet" href="css/theme.css?v=20261212210454"><script defer src="js/theme.js?v=20261212210454"></script><!--fc-end-->
<script>try{if(localStorage.getItem("fc-theme")==="light")document.documentElement.setAttribute("data-theme","light")}catch(e){}</script>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/light.css">
<script defer src="${pageContext.request.contextPath}/js/mode.js"></script>
</head>

<body>

    <div class="edit-container">

        <h1>FoodiesCorner</h1>
        <p class="subtitle">Update Your Profile</p>

        <form action="updateProfile" method="post">

            <div class="form-group">
                <label>Username</label>
                <input type="text" name="username"
                       value="<%= user.getUsername() %>" required>
            </div>

            <div class="form-group">
                <label>Email ID</label>
                <input type="email" name="email"
                       value="<%= user.getEmail() %>" required>
            </div>

            <div class="form-group">
                <label>Address</label>
                <textarea name="address" required><%= user.getAddress() %></textarea>
            </div>

            <div class="form-group">
                <label>New Password</label>
                <input type="password" name="password"
                       placeholder="Enter new password" required>
            </div>

            <button type="submit" class="update-btn">
                Update Profile
            </button>

        </form>

        <a href="profile" class="back-link">Back to Profile</a>

    </div>

</body>
</html>
