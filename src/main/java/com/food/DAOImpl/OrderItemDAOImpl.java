/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */

package com.food.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.food.DB.DBConnection;
import com.food.model.OrderItem;

public class OrderItemDAOImpl {

    public void addOrderItem(OrderItem orderItem) {

        String sql = "INSERT INTO OrderItem (OrderID, MenuID, Quantity, Price) VALUES (?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, orderItem.getOrderId());

            pstmt.setInt(2, orderItem.getMenuId());

            pstmt.setInt(3, orderItem.getQuantity());

            pstmt.setDouble(4, orderItem.getItemTotal());

            pstmt.executeUpdate();

        } catch (SQLException e) {

            e.printStackTrace();
        }
    }
}
