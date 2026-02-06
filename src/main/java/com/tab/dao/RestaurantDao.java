package com.tab.dao;

import java.util.List;
import com.tab.model.Restaurant;

public interface RestaurantDao {

    int addRestaurant(Restaurant restaurant);

    Restaurant getRestaurantById(int restaurantId);

    List<Restaurant> getAllRestaurants();

    Restaurant getRestaurantByOwnerId(int ownerId);

    int updateRestaurant(Restaurant restaurant);

    int deleteRestaurant(int restaurantId);
}
