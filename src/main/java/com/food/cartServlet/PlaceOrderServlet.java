/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */

package com.food.cartServlet;

import java.io.IOException;
import java.util.Map;

import com.food.model.Cart;
import com.food.model.CartItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/placeOrder")
public class PlaceOrderServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null || cart.getItems().isEmpty()) {

            session.setAttribute("cartMessage", "Your cart is empty.");

            resp.sendRedirect(req.getContextPath() + "/cart.jsp");
            return;
        }

        // Calculate total before clearing cart

        double total = 0;

        Map<Integer, CartItem> items = cart.getItems();

        for (CartItem item : items.values()) {

            total += item.getPrice() * item.getQuantity();
        }

        // Store order confirmation details

        session.setAttribute("orderTotal", total);

        session.setAttribute("orderMessage",
                "Your order has been placed successfully!");

        // Clear cart

        session.removeAttribute("cart");
        session.removeAttribute("lastRestaurantID");

        resp.sendRedirect(req.getContextPath() + "/orderSuccess.jsp");
    }
}
