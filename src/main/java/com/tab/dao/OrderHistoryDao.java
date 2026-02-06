package com.tab.dao;

import com.tab.model.OrderHistory;
import java.util.List;

public interface OrderHistoryDao {

    int addOrderHistory(OrderHistory history);

    List<OrderHistory> getHistoryByOrderId(int orderId);
}
