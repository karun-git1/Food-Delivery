package com.tab.controller;

import com.tab.dao.OrderDao;
import com.tab.dao.OrderItemDao;
import com.tab.daoImpl.OrderDaoImpl;
import com.tab.daoImpl.OrderItemDaoImpl;
import com.tab.model.Order;
import com.tab.model.OrderItem;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/restaurantOrderDetails")
public class RestaurantOrderDetailsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("loggedUser") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int orderId = Integer.parseInt(req.getParameter("orderId"));

        OrderDao orderDao = new OrderDaoImpl();
        OrderItemDao itemDao = new OrderItemDaoImpl();

        Order order = orderDao.getOrderById(orderId);
        List<OrderItem> items = itemDao.getItemsByOrderId(orderId);

        req.setAttribute("order", order);
        req.setAttribute("items", items);

        req.getRequestDispatcher("restaurantOrderDetails.jsp").forward(req, resp);
    }
}
