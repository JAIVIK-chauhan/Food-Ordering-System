package servlet;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.CashOnDeliveryPayment;
import model.Order;
import model.OrderItem;
import model.Payment;
import model.User;
import util.NotificationMockService;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = AuthUtil.getLoggedInUser(request);
        if (user == null) {
            response.sendRedirect("login.jsp?error=Please login first.");
            return;
        }

        HttpSession session = request.getSession();
        List<OrderItem> cart = getCart(session);
        if (cart.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/menu");
            return;
        }

        String address = request.getParameter("address");
        Payment payment = new CashOnDeliveryPayment();
        if (!payment.validate(address)) {
            response.sendRedirect("checkout.jsp?error=Valid delivery address is required.");
            return;
        }

        Order order = new Order(user.getId(), address.trim(), cart);
        try {
            int orderId = OrderDAO.placeOrder(order);
            String ref = NotificationMockService.sendOrderConfirmation(user, orderId, order.getTotal(), address.trim());
            session.removeAttribute("cart");
            String success = urlEncode("Order placed successfully. Order ID: " + orderId);
            String email = urlEncode("Email confirmation sent to " + user.getEmail() + " (mock)");
            String sms = urlEncode("SMS confirmation sent to registered mobile (mock)");
            String refEncoded = urlEncode("Notification Ref: " + ref);
            response.sendRedirect("checkout.jsp?message=" + success + "&emailNote=" + email + "&smsNote=" + sms + "&refNote=" + refEncoded);
        } catch (SQLException ex) {
            response.sendRedirect("checkout.jsp?error=" + urlEncode(ex.getMessage()));
        }
    }

    @SuppressWarnings("unchecked")
    private List<OrderItem> getCart(HttpSession session) {
        Object cartObj = session.getAttribute("cart");
        if (cartObj instanceof List<?>) {
            return (List<OrderItem>) cartObj;
        }
        List<OrderItem> cart = new ArrayList<>();
        session.setAttribute("cart", cart);
        return cart;
    }

    private String urlEncode(String value) {
        return URLEncoder.encode(value, StandardCharsets.UTF_8);
    }
}
