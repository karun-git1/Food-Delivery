package com.tab.daoImpl;

import com.tab.dao.OrderHistoryDao;
import com.tab.model.OrderHistory;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderHistoryDaoImpl implements OrderHistoryDao {

    private static final String URL = "jdbc:mysql://localhost:3306/tabfoods";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "nuraK@1234";

    private Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }

    @Override
    public int addOrderHistory(OrderHistory history) {

        String sql = "INSERT INTO order_history (order_id, status, remarks) VALUES (?, ?, ?)";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, history.getOrderId());
            ps.setString(2, history.getStatus());
            ps.setString(3, history.getRemarks());

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    @Override
    public List<OrderHistory> getHistoryByOrderId(int orderId) {

        List<OrderHistory> list = new ArrayList<>();

        String sql = "SELECT * FROM order_history WHERE order_id=?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, orderId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                OrderHistory history = new OrderHistory();
                history.setOrderHistoryId(rs.getInt("order_history_id"));
                history.setOrderId(rs.getInt("order_id"));
                history.setStatus(rs.getString("status"));
                history.setRemarks(rs.getString("remarks"));
                history.setChangedAt(rs.getTimestamp("changed_at"));

                list.add(history);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }
}
