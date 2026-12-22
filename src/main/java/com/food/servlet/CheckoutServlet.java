/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */

package com.food.servlet;

import java.io.IOException;
import java.sql.Timestamp;

import com.food.DAOImpl.OrderDAOImpl;
import com.food.DAOImpl.OrderItemDAOImpl;

import com.food.model.Cart;
import com.food.model.CartItem;
import com.food.model.Order;
import com.food.model.OrderItem;
import com.food.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        User user = (User) session.getAttribute("user");

        Cart cart = (Cart) session.getAttribute("cart");

        Integer restaurantId = (Integer) session.getAttribute("restaurantID");

        Double grandTotal = (Double) session.getAttribute("grandTotal");

        if (user != null) {

            if (cart != null && !cart.getItems().isEmpty()) {

                int userId = user.getUserID();

                String paymentMethod = req.getParameter("paymentMethod");

                // Get customer details from checkout form
                String customerName = req.getParameter("customerName");

                String phone = req.getParameter("phone");

                String deliveryAddress = req.getParameter("address");

                String city = req.getParameter("city");

                String pincode = req.getParameter("pincode");

                String addressType = req.getParameter("addressType");
                System.out.println("Customer Name: " + customerName);
                System.out.println("Phone: " + phone);
                System.out.println("Address: " + deliveryAddress);
                System.out.println("City: " + city);
                System.out.println("Pincode: " + pincode);
                System.out.println("Address Type: " + addressType);

                Order order = new Order(
                        userId,
                        restaurantId,
                        new Timestamp(System.currentTimeMillis()),
                        grandTotal,
                        "Pending",
                        paymentMethod
                );

                // Set customer details in Order object
                order.setCustomerName(customerName);

                order.setPhone(phone);

                order.setDeliveryAddress(deliveryAddress);

                order.setCity(city);

                order.setPincode(pincode);

                order.setAddressType(addressType);

                OrderDAOImpl orderDAOImpl = new OrderDAOImpl();

                int orderId = orderDAOImpl.addOrder(order);

                if (orderId > 0) {

                    OrderItemDAOImpl orderItemDAOImpl = new OrderItemDAOImpl();

                    for (CartItem cartItem : cart.getItems().values()) {

                        int menuId = cartItem.getMenuID();

                        int quantity = cartItem.getQuantity();

                        double price = cartItem.getPrice();

                        OrderItem orderItem = new OrderItem(
                                orderId,
                                menuId,
                                quantity,
                                price
                        );

                        orderItemDAOImpl.addOrderItem(orderItem);
                    }

                    session.removeAttribute("restaurantID");

                    session.removeAttribute("cart");

                    session.removeAttribute("grandTotal");

                    resp.sendRedirect("orderConfirmation.jsp");

                } else {

                    resp.sendRedirect("cart.jsp");
                }

            } else {

                resp.sendRedirect("cart.jsp");
            }

        } else {

            RequestDispatcher rd = req.getRequestDispatcher("login.html");

            rd.forward(req, resp);
        }
    }
}
