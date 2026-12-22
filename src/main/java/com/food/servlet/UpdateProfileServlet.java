/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */

package com.food.servlet;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import com.food.DAOImpl.UserDAOImpl;
import com.food.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/updateProfile")
public class UpdateProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        User user = (User) session.getAttribute("user");

        if (user == null) {
            resp.sendRedirect("login.html");
            return;
        }

        String username = req.getParameter("username");
        String email = req.getParameter("email");
        String address = req.getParameter("address");
        String password = req.getParameter("password");

        String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt(12));

        user.setUsername(username);
        user.setEmail(email);
        user.setAddress(address);
        user.setPassword(hashedPassword);

        UserDAOImpl userDAOImpl = new UserDAOImpl();

        int result = userDAOImpl.updateUser(user);

        if (result == 1) {
            session.setAttribute("user", user);
            resp.sendRedirect("profile");
        } else {
            resp.sendRedirect("editProfile.jsp");
        }
    }
}
