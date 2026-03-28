package model;

import java.util.List;

public class Order {
    private final int userId;
    private final String address;
    private final List<OrderItem> items;

    public Order(int userId, String address, List<OrderItem> items) {
        this.userId = userId;
        this.address = address;
        this.items = items;
    }

    public int getUserId() {
        return userId;
    }

    public String getAddress() {
        return address;
    }

    public List<OrderItem> getItems() {
        return items;
    }

    public double getTotal() {
        double total = 0.0;
        for (OrderItem item : items) {
            total += item.getLineTotal();
        }
        return total;
    }
}
