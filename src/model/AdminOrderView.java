package model;

public class AdminOrderView {
    private final int orderId;
    private final String customerName;
    private final String customerEmail;
    private final double total;
    private final String address;
    private final String status;
    private final String createdAt;

    public AdminOrderView(int orderId, String customerName, String customerEmail,
                          double total, String address, String status, String createdAt) {
        this.orderId = orderId;
        this.customerName = customerName;
        this.customerEmail = customerEmail;
        this.total = total;
        this.address = address;
        this.status = status;
        this.createdAt = createdAt;
    }

    public int getOrderId() {
        return orderId;
    }

    public String getCustomerName() {
        return customerName;
    }

    public String getCustomerEmail() {
        return customerEmail;
    }

    public double getTotal() {
        return total;
    }

    public String getAddress() {
        return address;
    }

    public String getStatus() {
        return status;
    }

    public String getCreatedAt() {
        return createdAt;
    }
}
