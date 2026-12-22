/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */

package com.food.DAOImpl;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import org.mindrot.jbcrypt.BCrypt;

import com.food.DAO.UserDAO;
import com.food.model.User;

public class UserDAOImpl implements UserDAO {

    private static final String URL =
            "jdbc:mysql://localhost:3306/foodiescorner";

    private static final String USER = "root";

    // Use the same MySQL password as your other DAO classes
    private static final String PASSWORD = "YOUR_MYSQL_PASSWORD";

    private Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    // Register a new user
    @Override
    public int addUser(User user) {

        String query = "INSERT INTO User "
                + "(Username, Password, Email, Address, Role) "
                + "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, user.getUsername());
            ps.setString(2, user.getPassword());
            ps.setString(3, user.getEmail());
            ps.setString(4, user.getAddress());
            ps.setString(5, user.getRole());

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    // Login an existing user
    @Override
    public User loginUser(String email, String password) {

        String query = "SELECT * FROM User WHERE Email = ?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    String storedPassword = rs.getString("Password");

                    if (BCrypt.checkpw(password, storedPassword)) {

                        User user = new User(
                                rs.getString("Username"),
                                storedPassword,
                                rs.getString("Email"),
                                rs.getString("Address"),
                                rs.getString("Role")
                        );

                        user.setUserID(rs.getInt("UserID"));
                        user.setCreated(rs.getTimestamp("Created"));

                        // Update last login date
                        String updateQuery =
                                "UPDATE User SET LastLogin = CURRENT_TIMESTAMP "
                                + "WHERE UserID = ?";

                        try (PreparedStatement updatePS =
                                con.prepareStatement(updateQuery)) {

                            updatePS.setInt(1, user.getUserID());
                            updatePS.executeUpdate();
                        }

                        return user;
                    }
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }
    

@Override
public int updateUser(User user) {

    String query = "UPDATE User SET Username = ?, Email = ?, "
            + "Address = ?, Password = ? WHERE UserID = ?";

    try (Connection con = getConnection();
         PreparedStatement ps = con.prepareStatement(query)) {

        ps.setString(1, user.getUsername());
        ps.setString(2, user.getEmail());
        ps.setString(3, user.getAddress());
        ps.setString(4, user.getPassword());
        ps.setInt(5, user.getUserID());

        return ps.executeUpdate();

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return 0;
}


@Override
public User getUserByUserEmail(String email) {

    String query = "SELECT * FROM User WHERE Email = ?";

    try (Connection con = getConnection();
         PreparedStatement ps = con.prepareStatement(query)) {

        ps.setString(1, email);

        try (ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {

                User user = new User(
                        rs.getString("Username"),
                        rs.getString("Password"),
                        rs.getString("Email"),
                        rs.getString("Address"),
                        rs.getString("Role")
                );

                user.setUserID(rs.getInt("UserID"));
                user.setCreated(rs.getTimestamp("Created"));
                user.setLastLogin(rs.getTimestamp("LastLogin"));

                return user;
            }
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return null;
}

}
