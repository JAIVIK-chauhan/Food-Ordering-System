package model;

public class CashOnDeliveryPayment implements Payment {
    @Override
    public String getMethod() {
        return "Cash On Delivery";
    }

    @Override
    public boolean validate(String address) {
        return address != null && !address.trim().isEmpty();
    }
}
