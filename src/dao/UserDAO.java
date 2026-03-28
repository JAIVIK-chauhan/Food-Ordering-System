package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import model.Admin;
import model.Customer;
import model.User;
import util.DBConnection;

public class UserDAO {
    private UserDAO() {
    }

    public static void register(String name, String email, String password) throws SQLException {
        String sql = "INSERT INTO users(name, email, password) VALUES (?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.executeUpdate();
        }
    }

    public static User login(String email, String password) throws SQLException {
        String sql = "SELECT id, name, email, password FROM users WHERE email=? AND password=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, password);
            try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                    int id = rs.getInt("id");
                    String name = rs.getString("name");
                    String dbEmail = rs.getString("email");
                    String dbPassword = rs.getString("password");
                    if (isAdminEmail(dbEmail)) {
                        return new Admin(id, name, dbEmail, dbPassword);
                    }
                    return new Customer(id, name, dbEmail, dbPassword);
                }
            }
        }
        return null;
    }

    private static boolean isAdminEmail(String email) {
        return "admin@food.com".equalsIgnoreCase(email);
    }
}
