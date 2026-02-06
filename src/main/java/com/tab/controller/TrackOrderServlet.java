package com.tab.controller;

import com.tab.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/trackOrder")
public class TrackOrderServlet extends HttpServlet {

    private static final String URL = "jdbc:mysql://localhost:3306/tabfoods";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "nuraK@1234";

    private Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }

    public static class TrackHistory {
        private String status;
        private String remarks;
        private Timestamp changedAt;

        public String getStatus() {
            return status;
        }

        public void setStatus(String status) {
            this.status = status;
        }

        public String getRemarks() {
            return remarks;
        }

        public void setRemarks(String remarks) {
            this.remarks = remarks;
        }

        public Timestamp getChangedAt() {
            return changedAt;
        }

        public void setChangedAt(Timestamp changedAt) {
            this.changedAt = changedAt;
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

        // check if order belongs to user
        String checkSql = "SELECT order_id FROM orders WHERE order_id=? AND user_id=?";

        List<TrackHistory> historyList = new ArrayList<>();

        try (Connection con = getConnection();
             PreparedStatement psCheck = con.prepareStatement(checkSql)) {

            psCheck.setInt(1, orderId);
            psCheck.setInt(2, user.getUserId());

            ResultSet rsCheck = psCheck.executeQuery();

            if (!rsCheck.next()) {
                resp.sendRedirect("myOrders");
                return;
            }

            // fetch order history
            String sql = "SELECT status, remarks, changed_at FROM order_history WHERE order_id=? ORDER BY changed_at ASC";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, orderId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                TrackHistory h = new TrackHistory();
                h.setStatus(rs.getString("status"));
                h.setRemarks(rs.getString("remarks"));
                h.setChangedAt(rs.getTimestamp("changed_at"));

                historyList.add(h);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        req.setAttribute("orderId", orderId);
        req.setAttribute("historyList", historyList);

        req.getRequestDispatcher("trackOrder.jsp").forward(req, resp);
    }
}
