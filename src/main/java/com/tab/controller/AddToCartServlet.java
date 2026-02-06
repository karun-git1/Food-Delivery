package com.tab.controller;

import com.tab.dao.MenuDao;
import com.tab.daoImpl.MenuDaoImpl;
import com.tab.model.CartItem;
import com.tab.model.Menu;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.HashMap;

@WebServlet("/addToCart")
public class AddToCartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("loggedUser") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int menuId = Integer.parseInt(req.getParameter("menuId"));
        int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));

        // Fetch menu item details from DB
        MenuDao menuDao = new MenuDaoImpl();
        Menu menu = menuDao.getMenuById(menuId);

        if (menu == null) {
            resp.getWriter().println("Menu Item Not Found!");
            return;
        }

        // Cart stored in session
        HashMap<Integer, CartItem> cart =
                (HashMap<Integer, CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = new HashMap<>();
        }

        // Check if item already exists
        if (cart.containsKey(menuId)) {
            CartItem existingItem = cart.get(menuId);
            existingItem.setQuantity(existingItem.getQuantity() + 1);
        } else {
            CartItem newItem = new CartItem(
                    menu.getMenuId(),
                    menu.getName(),
                    menu.getPrice(),
                    1,
                    restaurantId
            );
            cart.put(menuId, newItem);
        }

        // Store cart back to session
        session.setAttribute("cart", cart);

        // Redirect to cart page
        resp.sendRedirect("cart.jsp");
    }
}
