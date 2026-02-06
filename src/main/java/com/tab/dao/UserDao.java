package com.tab.dao;

import com.tab.model.User;

public interface UserDao {

    int addUser(User user);

    User getUserByUsernameAndPassword(String username, String password);

    User getUserById(int userId);

    User getUserByUsername(String username);

    User getUserByEmail(String email);

    // ✅ Updated method (3 parameters)
    boolean checkUserExists(String username, String email, String phoneNo);

    int updatePassword(String username, String newPassword);

    int updateUser(User user);

    int deleteUser(int userId);
}
