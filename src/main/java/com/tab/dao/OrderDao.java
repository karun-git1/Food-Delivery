package com.tab.dao;

import com.tab.model.Order;
import java.util.List;

public interface OrderDao {

    int placeOrderAndReturnId(Order order);

    Order getOrderById(int orderId);

    List<Order> getOrdersByUserId(int userId);

    List<Order> getOrdersByRestaurantId(int restaurantId);

    int updateOrderStatus(int orderId, String status);
}
