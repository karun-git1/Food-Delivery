package com.tab.controller;

import com.tab.dao.MenuDao;
import com.tab.daoImpl.MenuDaoImpl;
import com.tab.model.Menu;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        // Session check
        if (session == null || session.getAttribute("loggedUser") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        // Get restaurantId from restaurants.jsp
        int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));

        MenuDao dao = new MenuDaoImpl();
        List<Menu> menuList = dao.getMenuByRestaurantId(restaurantId);

        // Send menu list to JSP
        req.setAttribute("menuList", menuList);
        req.setAttribute("restaurantId", restaurantId);

        // Forward to menu.jsp
        req.getRequestDispatcher("menu.jsp").forward(req, resp);
    }
}
