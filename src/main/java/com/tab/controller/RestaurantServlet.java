package com.tab.controller;

import com.tab.dao.RestaurantDao;
import com.tab.daoImpl.RestaurantDaoImpl;
import com.tab.model.Restaurant;
import com.tab.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/restaurants")
public class RestaurantServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // user must login
        if (session == null || session.getAttribute("loggedUser") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loggedUser");

        // if restaurant owner login, redirect dashboard
        if (user.getRole().equals("RESTAURANT")) {
            resp.sendRedirect("restaurantDashboard");
            return;
        }

        RestaurantDao dao = new RestaurantDaoImpl();
        List<Restaurant> list = dao.getAllRestaurants();

        req.setAttribute("restaurantList", list);
        req.getRequestDispatcher("restaurants.jsp").forward(req, resp);
    }
}
