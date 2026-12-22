/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */
package com.food.DAO;

import java.util.List;

import com.food.model.Restaurant;

public interface RestaurantDAO {
	
	    void addRestaurant(Restaurant restaurant);
	    Restaurant getRestaurant(int restaurantId);
	    void updateRestaurant(Restaurant restaurant);
	    void deleteRestaurant(int restaurantId);
	    List<Restaurant> getAllRestaurants();

}
