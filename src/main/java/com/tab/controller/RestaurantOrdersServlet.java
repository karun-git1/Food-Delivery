package com.tab.controller;

import com.tab.dao.OrderDao;
import com.tab.dao.RestaurantDao;
import com.tab.daoImpl.OrderDaoImpl;
import com.tab.daoImpl.RestaurantDaoImpl;
import com.tab.model.Order;
import com.tab.model.Restaurant;
import com.tab.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/restaurantOrders")
public class RestaurantOrdersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("loggedUser") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loggedUser");

        if (!user.getRole().equals("RESTAURANT")) {
            resp.getWriter().println("Access Denied!");
            return;
        }

        RestaurantDao restaurantDao = new RestaurantDaoImpl();
        Restaurant restaurant = restaurantDao.getRestaurantByOwnerId(user.getUserId());

        if (restaurant == null) {
            resp.getWriter().println("Restaurant not found!");
            return;
        }

        OrderDao orderDao = new OrderDaoImpl();
        List<Order> orders = orderDao.getOrdersByRestaurantId(restaurant.getRestaurantId());

        req.setAttribute("ordersList", orders);
        req.setAttribute("restaurant", restaurant);

        req.getRequestDispatcher("restaurantOrders.jsp").forward(req, resp);
    }
}
