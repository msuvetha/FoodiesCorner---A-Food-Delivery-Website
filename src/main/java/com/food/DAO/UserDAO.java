/*
 * Foodies Corner
 * Copyright (c) 2026 Suvetha. All rights reserved.
 * Designed and developed by Suvetha.
 */

package com.food.DAO;

import com.food.model.User;

public interface UserDAO {
	int addUser(User user);

	User loginUser(String email, String password);

	User getUserByUserEmail(String email);

	int updateUser(User user);
}
