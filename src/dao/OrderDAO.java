package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import model.AdminOrderView;
import model.Order;
import model.OrderItem;
import util.DBConnection;

public class OrderDAO {
    private OrderDAO() {
    }

    public static int placeOrder(Order order) throws SQLException {
        ensureOrderColumns();
        String orderSql = "INSERT INTO orders(user_id, total, address, status, created_at) VALUES (?, ?, ?, 'PENDING', NOW())";
        String orderItemSql = "INSERT INTO order_items(order_id, food_id, quantity) VALUES (?, ?, ?)";
        try (Connection con = DBConnection.getConnection()) {
            // Keep order + order_items writes atomic so partial orders are never saved.
            con.setAutoCommit(false);
            try {
                int orderId;
                try (PreparedStatement orderPs = con.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS)) {
                    orderPs.setInt(1, order.getUserId());
                    orderPs.setDouble(2, order.getTotal());
                    orderPs.setString(3, order.getAddress());
                    orderPs.executeUpdate();
                    try (ResultSet keys = orderPs.getGeneratedKeys()) {
                        if (!keys.next()) {
                            throw new SQLException("Unable to generate order id.");
                        }
                        orderId = keys.getInt(1);
                    }
                }

                try (PreparedStatement itemPs = con.prepareStatement(orderItemSql)) {
                    for (OrderItem item : order.getItems()) {
                        itemPs.setInt(1, orderId);
                        itemPs.setInt(2, item.getFoodId());
                        itemPs.setInt(3, item.getQuantity());
                        itemPs.addBatch();
                    }
                    itemPs.executeBatch();
                }

                con.commit();
                return orderId;
            } catch (SQLException ex) {
                con.rollback();
                throw ex;
            } finally {
                con.setAutoCommit(true);
            }
        }
    }

    public static List<AdminOrderView> getAllForAdmin() throws SQLException {
        ensureOrderColumns();
        String sql = "SELECT o.id, u.name, u.email, o.total, o.address, o.status, o.created_at "
            + "FROM orders o JOIN users u ON o.user_id=u.id ORDER BY o.id DESC";
        List<AdminOrderView> rows = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Timestamp ts = rs.getTimestamp("created_at");
                String createdAt = "";
                if (ts != null) {
                    createdAt = new SimpleDateFormat("yyyy-MM-dd HH:mm").format(new Date(ts.getTime()));
                }
                rows.add(new AdminOrderView(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getString("email"),
                    rs.getDouble("total"),
                    rs.getString("address"),
                    rs.getString("status"),
                    createdAt
                ));
            }
        }
        return rows;
    }

    public static void updateOrderStatus(int orderId, String status) throws SQLException {
        ensureOrderColumns();
        String normalized = normalizeStatus(status);
        String sql = "UPDATE orders SET status=? WHERE id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, normalized);
            ps.setInt(2, orderId);
            ps.executeUpdate();
        }
    }

    private static String normalizeStatus(String status) {
        if ("DELIVERED".equalsIgnoreCase(status)) {
            return "DELIVERED";
        }
        if ("CANCELLED".equalsIgnoreCase(status)) {
            return "CANCELLED";
        }
        return "PENDING";
    }

    private static void ensureOrderColumns() throws SQLException {
        addColumnIfMissing("ALTER TABLE orders ADD COLUMN status VARCHAR(20) NOT NULL DEFAULT 'PENDING'");
        addColumnIfMissing("ALTER TABLE orders ADD COLUMN created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP");
    }

    private static void addColumnIfMissing(String sql) throws SQLException {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.executeUpdate();
        } catch (SQLException ex) {
            String msg = ex.getMessage() == null ? "" : ex.getMessage().toLowerCase();
            if (!msg.contains("duplicate column")) {
                throw ex;
            }
        }
    }
}
