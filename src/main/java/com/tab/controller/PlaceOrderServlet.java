package com.tab.controller;

import com.tab.model.CartItem;
import com.tab.model.User;

import java.io.IOException;
import java.sql.*;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/placeOrder")
public class PlaceOrderServlet extends HttpServlet {

    private static final String URL = "jdbc:mysql://localhost:3306/tabfoods";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "nuraK@1234";

    private Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("loggedUser") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loggedUser");

        Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");

        if (cart == null || cart.isEmpty()) {
            resp.sendRedirect("cart.jsp");
            return;
        }

        String paymentMode = req.getParameter("paymentMode");
        String deliveryAddress = req.getParameter("deliveryAddress");

        if (paymentMode == null || paymentMode.trim().isEmpty() ||
            deliveryAddress == null || deliveryAddress.trim().isEmpty()) {
            resp.sendRedirect("checkout.jsp");
            return;
        }

        // Calculate total amount
        double totalAmount = 0;
        int restaurantId = 0;

        for (CartItem item : cart.values()) {
            totalAmount += item.getPrice() * item.getQuantity();
            restaurantId = item.getRestaurantId(); // all items from same restaurant
        }

        Connection con = null;

        try {
            con = getConnection();
            con.setAutoCommit(false); // transaction start

            // Insert into orders table
            String orderSql = "INSERT INTO orders (restaurant_id, user_id, total_amount, mode_of_payment, status) " +
                              "VALUES (?, ?, ?, ?, 'PLACED')";

            PreparedStatement psOrder = con.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS);
            psOrder.setInt(1, restaurantId);
            psOrder.setInt(2, user.getUserId());
            psOrder.setDouble(3, totalAmount);
            psOrder.setString(4, paymentMode);

            psOrder.executeUpdate();

            ResultSet rs = psOrder.getGeneratedKeys();
            int orderId = 0;

            if (rs.next()) {
                orderId = rs.getInt(1);
            }

            // Insert into order_items table
            String itemSql = "INSERT INTO order_items (order_id, menu_id, name, quantity, price, subtotal) " +
                             "VALUES (?, ?, ?, ?, ?, ?)";

            PreparedStatement psItem = con.prepareStatement(itemSql);

            for (CartItem item : cart.values()) {
                double subtotal = item.getPrice() * item.getQuantity();

                psItem.setInt(1, orderId);
                psItem.setInt(2, item.getMenuId());
                psItem.setString(3, item.getName());
                psItem.setInt(4, item.getQuantity());
                psItem.setDouble(5, item.getPrice());
                psItem.setDouble(6, subtotal);

                psItem.addBatch();
            }

            psItem.executeBatch();

            // Insert into order_history
            String historySql = "INSERT INTO order_history (order_id, status, remarks) VALUES (?, 'PLACED', ?)";
            PreparedStatement psHistory = con.prepareStatement(historySql);
            psHistory.setInt(1, orderId);
            psHistory.setString(2, "Order placed successfully. Delivery address: " + deliveryAddress);
            psHistory.executeUpdate();

            con.commit(); // save all

            // Clear cart after success
            session.removeAttribute("cart");

            // redirect success page
            resp.sendRedirect("orderSuccess.jsp?orderId=" + orderId);

        } catch (Exception e) {
            e.printStackTrace();

            try {
                if (con != null) con.rollback();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }

            resp.sendRedirect("cart.jsp");

        } finally {
            try {
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
