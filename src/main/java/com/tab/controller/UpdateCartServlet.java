package com.tab.controller;

import com.tab.model.CartItem;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.HashMap;

@WebServlet("/updateCart")
public class UpdateCartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("loggedUser") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int menuId = Integer.parseInt(req.getParameter("menuId"));
        int quantity = Integer.parseInt(req.getParameter("quantity"));

        HashMap<Integer, CartItem> cart =
                (HashMap<Integer, CartItem>) session.getAttribute("cart");

        if (cart != null && cart.containsKey(menuId)) {
            CartItem item = cart.get(menuId);

            if (quantity <= 0) {
                cart.remove(menuId);
            } else {
                item.setQuantity(quantity);
            }

            session.setAttribute("cart", cart);
        }

        resp.sendRedirect("cart.jsp");
    }
}
