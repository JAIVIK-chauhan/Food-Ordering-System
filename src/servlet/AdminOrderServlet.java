package servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import dao.OrderDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.AdminOrderView;
import model.User;

@WebServlet("/admin/orders")
public class AdminOrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = AuthUtil.getLoggedInUser(request);
        if (user == null || !user.isAdmin()) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=Admin login required.");
            return;
        }

        try {
            List<AdminOrderView> orders = OrderDAO.getAllForAdmin();
            request.setAttribute("orders", orders);
            request.getRequestDispatcher("/admin-orders.jsp").forward(request, response);
        } catch (SQLException ex) {
            request.setAttribute("error", "Unable to load orders: " + ex.getMessage());
            request.getRequestDispatcher("/admin-orders.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = AuthUtil.getLoggedInUser(request);
        if (user == null || !user.isAdmin()) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=Admin login required.");
            return;
        }

        try {
            int orderId = Integer.parseInt(request.getParameter("orderId"));
            String status = request.getParameter("status");
            OrderDAO.updateOrderStatus(orderId, status);
            response.sendRedirect(request.getContextPath() + "/admin/orders?message=Order%20updated");
        } catch (Exception ex) {
            response.sendRedirect(request.getContextPath() + "/admin/orders?error=" + ex.getMessage().replace(" ", "%20"));
        }
    }
}
