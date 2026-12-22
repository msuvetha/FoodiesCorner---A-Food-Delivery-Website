/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */

package com.food.DAO;

import java.util.List;

import com.food.model.Menu;

public interface MenuDAO {

    boolean addMenu(Menu menu);

    List<Menu> getMenuByRestaurantId(int restaurantID);

    boolean updateMenu(Menu menu);

    boolean deleteMenu(int menuID);
    
    Menu getMenuById(int menuID);

}
