/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */

package com.food.servlet;

import java.io.IOException;
import java.util.List;

import com.food.DAOImpl.MenuDAOImpl;
import com.food.DAOImpl.RestaurantDAOImpl;
import com.food.model.Menu;
import com.food.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		// Get RestaurantID from the URL
		int restaurantID = Integer.parseInt(req.getParameter("restaurantID"));

		// Fetch menu items for the selected restaurant
		MenuDAOImpl menuDAOImpl = new MenuDAOImpl();

		List<Menu> allMenusByRestaurant = menuDAOImpl.getMenuByRestaurantId(restaurantID);

		for (Menu menu : allMenusByRestaurant) {

		}
		req.setAttribute("allMenusByRestaurant", allMenusByRestaurant);

		RequestDispatcher rd = req.getRequestDispatcher("menu.jsp");
		rd.forward(req, resp);

		/* Fetch selected restaurant details for resturant names*/
		  
		  RestaurantDAOImpl restaurantDAOImpl = new RestaurantDAOImpl();
		 
		  Restaurant restaurant = restaurantDAOImpl.getRestaurant(restaurantID);
		 
		  // Store data in request attributes req.setAttribute("allMenusByRestaurant",
			/* allMenusByRestaurant); req.setAttribute("restaurant", restaurant); */
		 
		
		 
	}
}
