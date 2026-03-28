package model;

public class OrderItem {
    private final int foodId;
    private final String foodName;
    private final int quantity;
    private final double unitPrice;

    public OrderItem(int foodId, String foodName, int quantity, double unitPrice) {
        this.foodId = foodId;
        this.foodName = foodName;
        this.quantity = quantity;
        this.unitPrice = unitPrice;
    }

    public int getFoodId() {
        return foodId;
    }

    public String getFoodName() {
        return foodName;
    }

    public int getQuantity() {
        return quantity;
    }

    public double getUnitPrice() {
        return unitPrice;
    }

    public double getLineTotal() {
        return quantity * unitPrice;
    }
}
