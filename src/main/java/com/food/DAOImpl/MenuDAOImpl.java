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
import java.util.ArrayList;
import java.util.List;

import com.food.DAO.MenuDAO;
import com.food.model.Menu;

public class MenuDAOImpl implements MenuDAO {

    private static final String URL =
            "jdbc:mysql://localhost:3306/foodiescorner";

    private static final String USER = "root";
    private static final String PASSWORD = "YOUR_MYSQL_PASSWORD";

    // Database connection
    private Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    // Insert menu item
    @Override
    public boolean addMenu(Menu menu) {

        String query = "INSERT INTO Menu "
                + "(RestaurantID, Name, Price, Rating, Description, ImagePath) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(query)) {

            ps.setInt(1, menu.getRestaurantID());
            ps.setString(2, menu.getName());
            ps.setDouble(3, menu.getPrice());
            ps.setDouble(4, menu.getRating());
            ps.setString(5, menu.getDescription());
            ps.setString(6, menu.getImagePath());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // Display menu items of a particular restaurant
    @Override
    public List<Menu> getMenuByRestaurantId(int restaurantID) {

        List<Menu> menuList = new ArrayList<>();

        String query = "SELECT * FROM Menu WHERE RestaurantID = ?";

        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(query)) {

            ps.setInt(1, restaurantID);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Menu menu = new Menu();

                    menu.setMenuID(rs.getInt("MenuID"));
                    menu.setRestaurantID(rs.getInt("RestaurantID"));
                    menu.setName(rs.getString("Name"));
                    menu.setPrice(rs.getDouble("Price"));
                    menu.setRating(rs.getDouble("Rating"));
                    menu.setDescription(rs.getString("Description"));
                    menu.setImagePath(rs.getString("ImagePath"));

                    menuList.add(menu);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return menuList;
    }

    // Update menu item
    @Override
    public boolean updateMenu(Menu menu) {

        String query = "UPDATE Menu SET Name=?, Price=?, Rating=?, "
                + "Description=?, ImagePath=? WHERE MenuID=?";

        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(query)) {

            ps.setString(1, menu.getName());
            ps.setDouble(2, menu.getPrice());
            ps.setDouble(3, menu.getRating());
            ps.setString(4, menu.getDescription());
            ps.setString(5, menu.getImagePath());
            ps.setInt(6, menu.getMenuID());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // Delete menu item
    @Override
    public boolean deleteMenu(int menuID) {

        String query = "DELETE FROM Menu WHERE MenuID=?";

        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(query)) {

            ps.setInt(1, menuID);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    // Get a single menu item by MenuID
    @Override
    public Menu getMenuById(int menuID) {

        Menu menu = null;

        String query = "SELECT * FROM Menu WHERE MenuID = ?";

        try (Connection connection = getConnection();
             PreparedStatement ps = connection.prepareStatement(query)) {

            ps.setInt(1, menuID);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    menu = new Menu();

                    menu.setMenuID(rs.getInt("MenuID"));
                    menu.setRestaurantID(rs.getInt("RestaurantID"));
                    menu.setName(rs.getString("Name"));
                    menu.setPrice(rs.getDouble("Price"));
                    menu.setRating(rs.getDouble("Rating"));
                    menu.setDescription(rs.getString("Description"));
                    menu.setImagePath(rs.getString("ImagePath"));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return menu;
    }

}
