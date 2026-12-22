/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */
package com.food.servlet;

import java.io.IOException;
import java.util.List;

import com.food.DAOImpl.RestaurantDAOImpl;
import com.food.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/*
 * HomeServlet
 * -----------
 * This servlet is for the new "Home" page (home.jsp).
 * Open it in the browser with:  http://localhost:8080/FoodiesCorner/home
 *
 * It works exactly like RestaurantServlet:
 *   1. get all restaurants from the database using the DAO
 *   2. keep the list inside the request object
 *   3. forward the request to home.jsp, which shows the list
 *
 * Designed and developed by Suvetha.
 */
@WebServlet("/home")
public class HomeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
                         throws ServletException, IOException {

        // Step 1: fetch all restaurants from the database
        RestaurantDAOImpl restaurantDAOImpl = new RestaurantDAOImpl();
        List<Restaurant> allRestaurants = restaurantDAOImpl.getAllRestaurants();

        // Step 2: send the restaurant list to the JSP page
        req.setAttribute("allRestaurants", allRestaurants);

        // Step 3: forward the request to home.jsp
        RequestDispatcher rd = req.getRequestDispatcher("home.jsp");
        rd.forward(req, resp);
    }
}