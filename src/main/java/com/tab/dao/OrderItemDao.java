package com.tab.dao;

import com.tab.model.OrderItem;
import java.util.List;

public interface OrderItemDao {

    int addOrderItem(OrderItem item);

    List<OrderItem> getItemsByOrderId(int orderId);
}
