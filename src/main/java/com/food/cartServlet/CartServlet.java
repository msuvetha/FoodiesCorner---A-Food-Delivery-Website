/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */

package com.food.cartServlet;

import java.io.IOException;

import com.food.DAOImpl.MenuDAOImpl;
import com.food.model.Cart;
import com.food.model.CartItem;
import com.food.model.Menu;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cartServlet")
public class CartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        Cart cart = (Cart) session.getAttribute("cart");

        String action = req.getParameter("action");

        // Create a new cart only if it does not exist
        if (cart == null) {
            cart = new Cart();
        }

        if ("add".equals(action)) {
            addItemToCart(req, cart, session);
        }
        else if ("update".equals(action)) {
            updateItemToCart(req, cart);
        }
        else if ("delete".equals(action)) {
            removeItemFromCart(req, cart);
        }

        session.setAttribute("cart", cart);

        RequestDispatcher rd = req.getRequestDispatcher("cart.jsp");
        rd.forward(req, resp);
    }

    // Update item quantity
    private void updateItemToCart(HttpServletRequest req, Cart cart) {

        int menuId = Integer.parseInt(req.getParameter("menuID"));
        int quantity = Integer.parseInt(req.getParameter("quantity"));

        cart.updateItem(menuId, quantity);
    }

    // Remove item from cart
    private void removeItemFromCart(HttpServletRequest req, Cart cart) {

        int menuId = Integer.parseInt(req.getParameter("menuID"));

        cart.remove(menuId);
    }

    // Add item to cart
    private void addItemToCart(HttpServletRequest req, Cart cart,
            HttpSession session) {

        int menuId = Integer.parseInt(req.getParameter("menuID"));
        int quantity = Integer.parseInt(req.getParameter("quantity"));

        MenuDAOImpl menuDAOImpl = new MenuDAOImpl();

        Menu menu = menuDAOImpl.getMenuById(menuId);

        if (menu != null) {

            // Store the latest restaurant ID for Add More Items
            session.setAttribute("restaurantID", menu.getRestaurantID());

            CartItem cartItem = new CartItem(
                    menu.getMenuID(),
                    menu.getRestaurantID(),
                    menu.getName(),
                    menu.getPrice(),
                    menu.getImagePath(),
                    quantity
            );

            cart.addItem(cartItem);
        }
    }
}
