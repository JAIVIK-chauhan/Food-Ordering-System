package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

import model.FoodItem;
import model.MenuFoodItem;
import util.DBConnection;

public class FoodItemDAO {
    private static final Set<String> ALLOWED_ITEMS = new HashSet<>(Arrays.asList(
        "classic burger",
        "margherita pizza",
        "french fries",
        "cold coffee",
        "cheese sandwich",
        "pasta alfredo",
        "paneer wrap",
        "veg momos",
        "chocolate shake",
        "tandoori pizza",
        "garlic bread",
        "caesar salad",
        "farmhouse pizza",
        "veg loaded nachos",
        "paneer tikka sandwich"
    ));

    private FoodItemDAO() {
    }

    public static List<FoodItem> getAll() throws SQLException {
        List<FoodItem> items = new ArrayList<>();
        String sql = "SELECT id, name, price FROM food_items ORDER BY id";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                String itemName = rs.getString("name");
                if (itemName == null || !ALLOWED_ITEMS.contains(itemName.toLowerCase())) {
                    continue;
                }
                items.add(new MenuFoodItem(
                    rs.getInt("id"),
                    itemName,
                    rs.getDouble("price")
                ));
            }
        }
        return items;
    }

    public static void ensureDefaultMenuItems() throws SQLException {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement insertPs = con.prepareStatement("INSERT INTO food_items(name, price) VALUES (?, ?)")) {
            List<MenuFoodItem> defaults = Arrays.asList(
                new MenuFoodItem(0, "Classic Burger", 120.00),
                new MenuFoodItem(0, "Margherita Pizza", 250.00),
                new MenuFoodItem(0, "French Fries", 90.00),
                new MenuFoodItem(0, "Cold Coffee", 110.00),
                new MenuFoodItem(0, "Cheese Sandwich", 140.00),
                new MenuFoodItem(0, "Pasta Alfredo", 220.00),
                new MenuFoodItem(0, "Paneer Wrap", 180.00),
                new MenuFoodItem(0, "Veg Momos", 130.00),
                new MenuFoodItem(0, "Chocolate Shake", 150.00),
                new MenuFoodItem(0, "Tandoori Pizza", 290.00),
                new MenuFoodItem(0, "Garlic Bread", 125.00),
                new MenuFoodItem(0, "Caesar Salad", 170.00),
                new MenuFoodItem(0, "Farmhouse Pizza", 310.00),
                new MenuFoodItem(0, "Veg Loaded Nachos", 190.00),
                new MenuFoodItem(0, "Paneer Tikka Sandwich", 210.00)
            );

            for (MenuFoodItem item : defaults) {
                if (!existsByName(con, item.getName())) {
                    insertPs.setString(1, item.getName());
                    insertPs.setDouble(2, item.getPrice());
                    insertPs.executeUpdate();
                }
            }
        }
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

    private static boolean existsByName(Connection con, String name) throws SQLException {
        String sql = "SELECT 1 FROM food_items WHERE LOWER(name)=LOWER(?) LIMIT 1";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, name);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }
}
