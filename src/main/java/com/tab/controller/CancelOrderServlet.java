package com.tab.controller;

import com.tab.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/cancelOrder")
public class CancelOrderServlet extends HttpServlet {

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

        int orderId = Integer.parseInt(req.getParameter("orderId"));

        try (Connection con = getConnection()) {

            // Check order belongs to this user
            String checkSql = "SELECT status FROM orders WHERE order_id=? AND user_id=?";
            PreparedStatement psCheck = con.prepareStatement(checkSql);
            psCheck.setInt(1, orderId);
            psCheck.setInt(2, user.getUserId());

            ResultSet rs = psCheck.executeQuery();

            if (!rs.next()) {
                resp.sendRedirect("myOrders");
                return;
            }

            String status = rs.getString("status");

            // Allow cancel only if placed/confirmed
            if (status.equals("DELIVERED") || status.equals("CANCELLED")) {
                resp.sendRedirect("myOrders");
                return;
            }

            // Update order status
            String updateSql = "UPDATE orders SET status='CANCELLED' WHERE order_id=?";
            PreparedStatement psUpdate = con.prepareStatement(updateSql);
            psUpdate.setInt(1, orderId);
            psUpdate.executeUpdate();

            // Insert into order_history
            String historySql = "INSERT INTO order_history (order_id, status, remarks) VALUES (?, 'CANCELLED', ?)";
            PreparedStatement psHistory = con.prepareStatement(historySql);
            psHistory.setInt(1, orderId);
            psHistory.setString(2, "Order cancelled by user");
            psHistory.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        resp.sendRedirect("myOrders");
    }
}
