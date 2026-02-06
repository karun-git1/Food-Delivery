package com.tab.dao;

import com.tab.model.MenuItem;
import java.util.List;

public interface MenuItemDao {

    List<MenuItem> getMenuItemsByRestaurantId(int restaurantId);

    MenuItem getMenuItemById(int menuId);

    int addMenuItem(MenuItem item);

    int updateMenuItem(MenuItem item);

    int deleteMenuItem(int menuId);
}
