package com.tab.controller;

import com.tab.model.CartItem;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.HashMap;

@WebServlet("/deleteCartItem")
public class DeleteCartItemServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("loggedUser") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int menuId = Integer.parseInt(req.getParameter("menuId"));

        HashMap<Integer, CartItem> cart =
                (HashMap<Integer, CartItem>) session.getAttribute("cart");

        if (cart != null) {
            cart.remove(menuId);
            session.setAttribute("cart", cart);
        }

        resp.sendRedirect("cart.jsp");
    }
}
