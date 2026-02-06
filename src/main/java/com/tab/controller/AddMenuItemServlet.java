package com.tab.controller;

import com.tab.dao.MenuItemDao;
import com.tab.daoImpl.MenuItemDaoImpl;
import com.tab.model.MenuItem;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/addMenuItem")
public class AddMenuItemServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));
        String name = req.getParameter("name");
        double price = Double.parseDouble(req.getParameter("price"));
        String description = req.getParameter("description");
        String imagePath = req.getParameter("imagePath");
        boolean isAvailable = req.getParameter("isAvailable") != null;

        MenuItem item = new MenuItem();
        item.setRestaurantId(restaurantId);
        item.setName(name);
        item.setPrice(price);
        item.setDescription(description);
        item.setImagePath(imagePath);
        item.setAvailable(isAvailable);

        MenuItemDao dao = new MenuItemDaoImpl();
        dao.addMenuItem(item);

        resp.sendRedirect("restaurantDashboard");
    }
}
