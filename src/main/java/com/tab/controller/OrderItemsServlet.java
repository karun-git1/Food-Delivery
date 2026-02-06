package com.tab.controller;

import com.tab.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/orderItems")
public class OrderItemsServlet extends HttpServlet {

    private static final String URL = "jdbc:mysql://localhost:3306/tabfoods";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "nuraK@1234";

    private Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }

    public static class OrderItemDetails {
        private String name;
        private int quantity;
        private double price;
        private double subtotal;

        public String getName() {
            return name;
        }

        public void setName(String name) {
            this.name = name;
        }

        public int getQuantity() {
            return quantity;
        }

        public void setQuantity(int quantity) {
            this.quantity = quantity;
        }

        public double getPrice() {
            return price;
        }

        public void setPrice(double price) {
            this.price = price;
        }

        public double getSubtotal() {
            return subtotal;
        }

        public void setSubtotal(double subtotal) {
            this.subtotal = subtotal;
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

        int orderId = Integer.parseInt(req.getParameter("orderId"));

        List<OrderItemDetails> items = new ArrayList<>();
        double totalAmount = 0;

        // security check: order must belong to user
        String checkSql = "SELECT * FROM orders WHERE order_id=? AND user_id=?";

        try (Connection con = getConnection();
             PreparedStatement psCheck = con.prepareStatement(checkSql)) {

            psCheck.setInt(1, orderId);
            psCheck.setInt(2, user.getUserId());

            ResultSet rsCheck = psCheck.executeQuery();

            if (!rsCheck.next()) {
                resp.sendRedirect("myOrders");
                return;
            }

            // fetch order items
            String sql = "SELECT name, quantity, price, subtotal FROM order_items WHERE order_id=?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, orderId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                OrderItemDetails item = new OrderItemDetails();
                item.setName(rs.getString("name"));
                item.setQuantity(rs.getInt("quantity"));
                item.setPrice(rs.getDouble("price"));
                item.setSubtotal(rs.getDouble("subtotal"));

                totalAmount += rs.getDouble("subtotal");
                items.add(item);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        req.setAttribute("orderId", orderId);
        req.setAttribute("items", items);
        req.setAttribute("totalAmount", totalAmount);

        req.getRequestDispatcher("orderItems.jsp").forward(req, resp);
    }
}
