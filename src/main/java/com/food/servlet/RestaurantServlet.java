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

@WebServlet("/restaurant")
public class RestaurantServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
                         throws ServletException, IOException {

        RestaurantDAOImpl restaurantDAOImpl = new RestaurantDAOImpl();

        List<Restaurant> allRestaurants =
                restaurantDAOImpl.getAllRestaurants();

        // Print restaurants in console
        for (Restaurant restaurant : allRestaurants) {
            System.out.println(restaurant);
        }

        // Send restaurant list to JSP
        req.setAttribute("allRestaurants", allRestaurants);

        // Forward request to JSP
        RequestDispatcher rd =
                req.getRequestDispatcher("restaurant.jsp");

        rd.forward(req, resp);
    }
}






//
//package com.food.servlet;
//
//import java.io.IOException;
//import java.util.List;
//
//import com.food.DAOImpl.RestaurantDAOImpl;
//import com.food.model.Restaurant;
//
//import jakarta.servlet.RequestDispatcher;
//import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.HttpServlet;
//import jakarta.servlet.http.HttpServletRequest;
//import jakarta.servlet.http.HttpServletResponse;
//
//@WebServlet("/restaurant")
//public class RestaurantServlet extends HttpServlet {
//
//    @Override
//    protected void doGet(HttpServletRequest req,HttpServletResponse resp)throws ServletException, IOException {
//    	
// 
//        RestaurantDAOImpl restaurantDAOImpl = new RestaurantDAOImpl();
//        List<Restaurant> allRestaurants = restaurantDAOImpl.getAllRestaurants();
//
//        for (Restaurant restaurant : allRestaurants) {
//            System.out.println(restaurant);
//        }
//        
//        //printing all resturant cards inside req obj using for  loop
//        req.setAttribute("allRestaurants" , allRestaurants);
//        
//        
//        req.setAttribute("allRestaurants", allRestaurants);
//        
//        RequestDispatcher rd = req.getRequestDispatcher("restaurant.jsp");
//        rd.forward(req,resp);
//    }
//}
