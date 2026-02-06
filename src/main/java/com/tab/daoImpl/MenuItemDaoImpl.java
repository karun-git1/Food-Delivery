package com.tab.daoImpl;

import com.tab.dao.MenuItemDao;
import com.tab.model.MenuItem;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MenuItemDaoImpl implements MenuItemDao {

    private static final String URL = "jdbc:mysql://localhost:3306/tabfoods";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "nuraK@1234";

    private Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }

    @Override
    public List<MenuItem> getMenuItemsByRestaurantId(int restaurantId) {

        List<MenuItem> list = new ArrayList<>();

        String sql = "SELECT * FROM menu_items WHERE restaurant_id=?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, restaurantId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                MenuItem item = new MenuItem();
                item.setMenuId(rs.getInt("menu_id"));
                item.setName(rs.getString("name"));
                item.setPrice(rs.getDouble("price"));
                item.setDescription(rs.getString("description"));
                item.setImagePath(rs.getString("image_path"));
                item.setAvailable(rs.getBoolean("is_available"));
                item.setRating(rs.getDouble("rating"));
                item.setRestaurantId(rs.getInt("restaurant_id"));

                list.add(item);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public MenuItem getMenuItemById(int menuId) {

        String sql = "SELECT * FROM menu_items WHERE menu_id=?";
        MenuItem item = null;

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, menuId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                item = new MenuItem();
                item.setMenuId(rs.getInt("menu_id"));
                item.setName(rs.getString("name"));
                item.setPrice(rs.getDouble("price"));
                item.setDescription(rs.getString("description"));
                item.setImagePath(rs.getString("image_path"));
                item.setAvailable(rs.getBoolean("is_available"));
                item.setRating(rs.getDouble("rating"));
                item.setRestaurantId(rs.getInt("restaurant_id"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return item;
    }

    @Override
    public int addMenuItem(MenuItem item) {

        String sql = "INSERT INTO menu_items (name, price, description, image_path, is_available, restaurant_id) " +
                     "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, item.getName());
            ps.setDouble(2, item.getPrice());
            ps.setString(3, item.getDescription());
            ps.setString(4, item.getImagePath());
            ps.setBoolean(5, item.isAvailable());
            ps.setInt(6, item.getRestaurantId());

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    @Override
    public int updateMenuItem(MenuItem item) {

        String sql = "UPDATE menu_items SET name=?, price=?, description=?, image_path=?, is_available=? " +
                     "WHERE menu_id=?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, item.getName());
            ps.setDouble(2, item.getPrice());
            ps.setString(3, item.getDescription());
            ps.setString(4, item.getImagePath());
            ps.setBoolean(5, item.isAvailable());
            ps.setInt(6, item.getMenuId());

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    @Override
    public int deleteMenuItem(int menuId) {

        String sql = "DELETE FROM menu_items WHERE menu_id=?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, menuId);

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }
}
