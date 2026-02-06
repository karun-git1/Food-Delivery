package com.tab.controller;

import com.tab.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/myOrders")
public class MyOrdersServlet extends HttpServlet {

    private static final String URL = "jdbc:mysql://localhost:3306/tabfoods";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "nuraK@1234";

    private Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }

    public static class OrderDetails {
        private int orderId;
        private String restaurantName;
        private double totalAmount;
        private String paymentMode;
        private String status;
        private Timestamp createdAt;

        public int getOrderId() {
            return orderId;
        }

        public void setOrderId(int orderId) {
            this.orderId = orderId;
        }

        public String getRestaurantName() {
            return restaurantName;
        }

        public void setRestaurantName(String restaurantName) {
            this.restaurantName = restaurantName;
        }

        public double getTotalAmount() {
            return totalAmount;
        }

        public void setTotalAmount(double totalAmount) {
            this.totalAmount = totalAmount;
        }

        public String getPaymentMode() {
            return paymentMode;
        }

        public void setPaymentMode(String paymentMode) {
            this.paymentMode = paymentMode;
        }

        public String getStatus() {
            return status;
        }

        public void setStatus(String status) {
            this.status = status;
        }

        public Timestamp getCreatedAt() {
            return createdAt;
        }

        public void setCreatedAt(Timestamp createdAt) {
            this.createdAt = createdAt;
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);

        if (session == null || session.getAttribute("loggedUser") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loggedUser");

        List<OrderDetails> orderList = new ArrayList<>();

        String sql = "SELECT o.order_id, o.total_amount, o.mode_of_payment, o.status, o.created_at, r.name AS restaurant_name " +
                     "FROM orders o " +
                     "JOIN restaurants r ON o.restaurant_id = r.restaurant_id " +
                     "WHERE o.user_id = ? " +
                     "ORDER BY o.order_id DESC";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, user.getUserId());
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                OrderDetails od = new OrderDetails();
                od.setOrderId(rs.getInt("order_id"));
                od.setRestaurantName(rs.getString("restaurant_name"));
                od.setTotalAmount(rs.getDouble("total_amount"));
                od.setPaymentMode(rs.getString("mode_of_payment"));
                od.setStatus(rs.getString("status"));
                od.setCreatedAt(rs.getTimestamp("created_at"));

                orderList.add(od);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        req.setAttribute("orderList", orderList);
        req.getRequestDispatcher("myOrders.jsp").forward(req, resp);
    }
}
