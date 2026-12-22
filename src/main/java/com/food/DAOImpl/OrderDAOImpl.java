/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */

package com.food.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import com.food.DAO.OrderDAO;
import com.food.DB.DBConnection;
import com.food.model.Order;

public class OrderDAOImpl implements OrderDAO {

    @Override
    public int addOrder(Order order) {

        int orderId = 0;

        String sql = "INSERT INTO `Order` "
                + "(UserID, RestaurantID, OrderDate, TotalAmount, Status, PaymentMethod, "
                + "CustomerName, Phone, City, Pincode, AddressType, DeliveryAddress) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            pstmt.setInt(1, order.getUserId());

            pstmt.setInt(2, order.getRestaurantId());

            pstmt.setTimestamp(3, new java.sql.Timestamp(order.getOrderDate().getTime()));

            pstmt.setDouble(4, order.getTotalAmount());

            pstmt.setString(5, order.getStatus());

            pstmt.setString(6, order.getPaymentMethod());

            pstmt.setString(7, order.getCustomerName());

            pstmt.setString(8, order.getPhone());

            pstmt.setString(9, order.getCity());

            pstmt.setString(10, order.getPincode());

            pstmt.setString(11, order.getAddressType());

            pstmt.setString(12, order.getDeliveryAddress());

            pstmt.executeUpdate();

            ResultSet res = pstmt.getGeneratedKeys();

            if (res.next()) {

                orderId = res.getInt(1);
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return orderId;
    }
}
