package com.tab.dao;

import java.util.List;
import com.tab.model.Menu;

public interface MenuDao {

    // Add menu item
    int addMenu(Menu menu);

    // Get menu by ID
    Menu getMenuById(int menuId);

    // Get all menu items of a restaurant
    List<Menu> getMenuByRestaurantId(int restaurantId);

    // Update menu item
    int updateMenu(Menu menu);

    // Delete menu item
    int deleteMenu(int menuId);
}
