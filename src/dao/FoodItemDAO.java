package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.FoodItem;
import model.MenuFoodItem;
import util.DBConnection;

public class FoodItemDAO {
    private FoodItemDAO() {
    }

    public static List<FoodItem> getAll() throws SQLException {
        List<FoodItem> items = new ArrayList<>();
        String sql = "SELECT id, name, price FROM food_items ORDER BY id";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                items.add(new MenuFoodItem(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getDouble("price")
                ));
            }
        }
        return items;
    }

    public static FoodItem findById(int id) throws SQLException {
        String sql = "SELECT id, name, price FROM food_items WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new MenuFoodItem(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getDouble("price")
                    );
                }
            }
        }
        return null;
    }

    public static void addItem(String name, double price) throws SQLException {
        String sql = "INSERT INTO food_items(name, price) VALUES (?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, name);
            ps.setDouble(2, price);
            ps.executeUpdate();
        }
    }

    public static void removeItem(int id) throws SQLException {
        String sql = "DELETE FROM food_items WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
    }
}
