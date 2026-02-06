package com.tab.controller;

import com.tab.dao.MenuItemDao;
import com.tab.dao.RestaurantDao;
import com.tab.daoImpl.MenuItemDaoImpl;
import com.tab.daoImpl.RestaurantDaoImpl;
import com.tab.model.MenuItem;
import com.tab.model.Restaurant;
import com.tab.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/restaurantDashboard")
public class RestaurantDashboardServlet extends HttpServlet {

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
            resp.getWriter().println("Restaurant not found for this owner!");
            return;
        }

        MenuItemDao menuDao = new MenuItemDaoImpl();
        List<MenuItem> menuList = menuDao.getMenuItemsByRestaurantId(restaurant.getRestaurantId());

        req.setAttribute("restaurant", restaurant);
        req.setAttribute("menuList", menuList);

        req.getRequestDispatcher("restaurantDashboard.jsp").forward(req, resp);
    }
}
