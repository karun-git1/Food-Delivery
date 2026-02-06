package com.tab.controller;

import com.tab.dao.MenuItemDao;
import com.tab.daoImpl.MenuItemDaoImpl;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/deleteMenuItem")
public class DeleteMenuItemServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        int menuId = Integer.parseInt(req.getParameter("menuId"));

        MenuItemDao dao = new MenuItemDaoImpl();
        dao.deleteMenuItem(menuId);

        resp.sendRedirect("restaurantDashboard");
    }
}
