package com.tab.daoImpl;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tab.dao.RestaurantDao;
import com.tab.model.Restaurant;

public class RestaurantDaoImpl implements RestaurantDao {

    private static final String URL = "jdbc:mysql://localhost:3306/tabfoods";
    private static final String USERNAME = "root";
    private static final String PASSWORD = "nuraK@1234";

    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USERNAME, PASSWORD);
    }

    // ✅ ADD Restaurant
    @Override
    public int addRestaurant(Restaurant restaurant) {

        String sql = "INSERT INTO restaurants (name, image_path, rating, eta, cuisine_type, address, is_active, restaurant_owner_id) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, restaurant.getName());
            ps.setString(2, restaurant.getImagePath());
            ps.setDouble(3, restaurant.getRating());
            ps.setInt(4, restaurant.getEta());
            ps.setString(5, restaurant.getCuisineType());
            ps.setString(6, restaurant.getAddress());
            ps.setBoolean(7, restaurant.isActive());
            ps.setInt(8, restaurant.getRestaurantOwnerId());

            return ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return 0;
    }

    // ✅ GET Restaurant By ID
    @Override
    public Restaurant getRestaurantById(int restaurantId) {

        Restaurant r = null;
        String sql = "SELECT * FROM restaurants WHERE restaurant_id=?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, restaurantId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                r = extractRestaurant(rs);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return r;
    }

    // ✅ GET All Restaurants
    @Override
    public List<Restaurant> getAllRestaurants() {

        List<Restaurant> list = new ArrayList<>();
        String sql = "SELECT * FROM restaurants WHERE is_active=1";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                list.add(extractRestaurant(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // ✅ GET Restaurant By Owner ID
    @Override
    public Restaurant getRestaurantByOwnerId(int ownerId) {

        Restaurant r = null;
        String sql = "SELECT * FROM restaurants WHERE restaurant_owner_id=?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, ownerId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                r = extractRestaurant(rs);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return r;
    }

    // ✅ UPDATE Restaurant
    @Override
    public int updateRestaurant(Restaurant restaurant) {

        String sql = "UPDATE restaurants SET name=?, image_path=?, rating=?, eta=?, cuisine_type=?, address=?, is_active=? "
                   + "WHERE restaurant_id=?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, restaurant.getName());
            ps.setString(2, restaurant.getImagePath());
            ps.setDouble(3, restaurant.getRating());
            ps.setInt(4, restaurant.getEta());
            ps.setString(5, restaurant.getCuisineType());
            ps.setString(6, restaurant.getAddress());
            ps.setBoolean(7, restaurant.isActive());
            ps.setInt(8, restaurant.getRestaurantId());

            return ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return 0;
    }

    // ✅ DELETE Restaurant
    @Override
    public int deleteRestaurant(int restaurantId) {

        String sql = "DELETE FROM restaurants WHERE restaurant_id=?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, restaurantId);
            return ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return 0;
    }

    // ✅ COMMON METHOD (Helper)
    private Restaurant extractRestaurant(ResultSet rs) throws Exception {

        Restaurant r = new Restaurant();
        r.setRestaurantId(rs.getInt("restaurant_id"));
        r.setName(rs.getString("name"));
        r.setImagePath(rs.getString("image_path"));
        r.setRating(rs.getDouble("rating"));
        r.setEta(rs.getInt("eta"));
        r.setCuisineType(rs.getString("cuisine_type"));
        r.setAddress(rs.getString("address"));
        r.setActive(rs.getBoolean("is_active"));
        r.setRestaurantOwnerId(rs.getInt("restaurant_owner_id"));

        return r;
    }
}
