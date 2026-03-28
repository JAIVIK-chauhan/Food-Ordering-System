package util;

import java.util.UUID;

import model.User;

public class NotificationMockService {
    private NotificationMockService() {
    }

    public static String sendOrderConfirmation(User user, int orderId, double total, String address) {
        String ref = "MOCK-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();
        String emailMsg = "EMAIL MOCK => to=" + user.getEmail() + ", orderId=" + orderId
            + ", total=" + total + ", address=" + address + ", ref=" + ref;
        String smsMsg = "SMS MOCK => to=registered-mobile, orderId=" + orderId
            + ", status=CONFIRMED, ref=" + ref;

        System.out.println(emailMsg);
        System.out.println(smsMsg);
        return ref;
    }
}
