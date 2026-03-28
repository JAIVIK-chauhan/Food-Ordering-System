package servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import dao.FoodItemDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.FoodItem;
import model.OrderItem;
import model.User;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = AuthUtil.getLoggedInUser(request);
        if (user == null) {
            response.sendRedirect("login.jsp?error=Please login first.");
            return;
        }
        request.getRequestDispatcher("/cart.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = AuthUtil.getLoggedInUser(request);
        if (user == null) {
            response.sendRedirect("login.jsp?error=Please login first.");
            return;
        }

        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        List<OrderItem> cart = getCart(session);

        if ("remove".equalsIgnoreCase(action)) {
            int removeFoodId = parseInt(request.getParameter("foodId"), -1);
            cart.removeIf(item -> item.getFoodId() == removeFoodId);
            session.setAttribute("cart", cart);
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        int foodId = parseInt(request.getParameter("foodId"), -1);
        int quantity = parseInt(request.getParameter("quantity"), 1);
        if (foodId <= 0 || quantity <= 0) {
            response.sendRedirect(request.getContextPath() + "/menu");
            return;
        }

        try {
            FoodItem foodItem = FoodItemDAO.findById(foodId);
            if (foodItem == null) {
                response.sendRedirect(request.getContextPath() + "/menu");
                return;
            }

            boolean updated = false;
            for (int i = 0; i < cart.size(); i++) {
                OrderItem item = cart.get(i);
                if (item.getFoodId() == foodId) {
                    // If item is already in cart, increase quantity instead of adding a duplicate row.
                    cart.set(i, new OrderItem(foodId, item.getFoodName(), item.getQuantity() + quantity, item.getUnitPrice()));
                    updated = true;
                    break;
                }
            }
            if (!updated) {
                cart.add(new OrderItem(foodId, foodItem.getName(), quantity, foodItem.getPrice()));
            }
            session.setAttribute("cart", cart);
            response.sendRedirect(request.getContextPath() + "/cart");
        } catch (SQLException ex) {
            response.sendRedirect("menu.jsp?error=" + ex.getMessage().replace(" ", "%20"));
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

    private int parseInt(String value, int defaultValue) {
        try {
            return Integer.parseInt(value);
        } catch (NumberFormatException ex) {
            return defaultValue;
        }
    }
}
