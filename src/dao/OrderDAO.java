package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import model.Order;
import model.OrderItem;
import util.DBConnection;

public class OrderDAO {
    private OrderDAO() {
    }

    public static int placeOrder(Order order) throws SQLException {
        String orderSql = "INSERT INTO orders(user_id, total, address) VALUES (?, ?, ?)";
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
}
