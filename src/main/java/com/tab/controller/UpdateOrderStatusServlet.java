package com.tab.controller;

import com.tab.dao.OrderDao;
import com.tab.dao.OrderHistoryDao;
import com.tab.daoImpl.OrderDaoImpl;
import com.tab.daoImpl.OrderHistoryDaoImpl;
import com.tab.model.OrderHistory;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/updateOrderStatus")
public class UpdateOrderStatusServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int orderId = Integer.parseInt(req.getParameter("orderId"));
        String status = req.getParameter("status");
        String remarks = req.getParameter("remarks");

        OrderDao orderDao = new OrderDaoImpl();
        OrderHistoryDao historyDao = new OrderHistoryDaoImpl();

        // update order table
        orderDao.updateOrderStatus(orderId, status);

        // insert into history table
        OrderHistory history = new OrderHistory();
        history.setOrderId(orderId);
        history.setStatus(status);
        history.setRemarks(remarks);

        historyDao.addOrderHistory(history);

        resp.sendRedirect("restaurantOrderDetails?orderId=" + orderId);
    }
}
