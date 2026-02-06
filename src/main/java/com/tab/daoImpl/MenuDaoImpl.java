package com.tab.daoImpl;

import com.tab.dao.MenuDao;
import com.tab.model.Menu;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MenuDaoImpl implements MenuDao {

    private static final String URL = "jdbc:mysql://localhost:3306/tabfoods";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "nuraK@1234";

    private Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }

    @Override
    public int addMenu(Menu menu) {
        String sql = "INSERT INTO menu_items " +
                "(name, price, description, image_path, is_available, rating, restaurant_id) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, menu.getName());
            ps.setDouble(2, menu.getPrice());
            ps.setString(3, menu.getDescription());
            ps.setString(4, menu.getImagePath());
            ps.setBoolean(5, menu.isAvailable());
            ps.setDouble(6, menu.getRating());
            ps.setInt(7, menu.getRestaurantId());

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public Menu getMenuById(int menuId) {
        String sql = "SELECT * FROM menu_items WHERE menu_id = ?";
        Menu menu = null;

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, menuId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                menu = extractMenu(rs);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return menu;
    }

    @Override
    public List<Menu> getMenuByRestaurantId(int restaurantId) {
        String sql = "SELECT * FROM menu_items WHERE restaurant_id = ?";
        List<Menu> menuList = new ArrayList<>();

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, restaurantId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                menuList.add(extractMenu(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return menuList;
    }

    @Override
    public int updateMenu(Menu menu) {
        String sql = "UPDATE menu_items SET name=?, price=?, description=?, " +
                "image_path=?, is_available=?, rating=? WHERE menu_id=?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, menu.getName());
            ps.setDouble(2, menu.getPrice());
            ps.setString(3, menu.getDescription());
            ps.setString(4, menu.getImagePath());
            ps.setBoolean(5, menu.isAvailable());
            ps.setDouble(6, menu.getRating());
            ps.setInt(7, menu.getMenuId());

            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    @Override
    public int deleteMenu(int menuId) {
        String sql = "DELETE FROM menu_items WHERE menu_id = ?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, menuId);
            return ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    // 🔁 Helper method
    private Menu extractMenu(ResultSet rs) throws SQLException {
        Menu menu = new Menu();
        menu.setMenuId(rs.getInt("menu_id"));
        menu.setName(rs.getString("name"));
        menu.setPrice(rs.getDouble("price"));
        menu.setDescription(rs.getString("description"));
        menu.setImagePath(rs.getString("image_path"));
        menu.setAvailable(rs.getBoolean("is_available"));
        menu.setRating(rs.getDouble("rating"));
        menu.setRestaurantId(rs.getInt("restaurant_id"));
        return menu;
    }
}
