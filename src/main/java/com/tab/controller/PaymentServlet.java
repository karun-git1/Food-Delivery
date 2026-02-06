package com.tab.controller;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/payment")
public class PaymentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));
        String paymentMode = req.getParameter("paymentMode");

        resp.sendRedirect("placeOrder?restaurantId=" + restaurantId + "&paymentMode=" + paymentMode);
    }
}
