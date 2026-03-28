package servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.OrderItem;
import model.User;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = AuthUtil.getLoggedInUser(request);
        if (user == null) {
            response.sendRedirect("login.jsp?error=Please login first.");
            return;
        }

        HttpSession session = request.getSession();
        Object cart = session.getAttribute("cart");
        if (!(cart instanceof List<?>) || ((List<?>) cart).isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/menu");
            return;
        }

        request.getRequestDispatcher("/checkout.jsp").forward(request, response);
    }
}
