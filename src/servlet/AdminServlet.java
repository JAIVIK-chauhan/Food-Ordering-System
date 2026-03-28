package servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import dao.FoodItemDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.FoodItem;
import model.User;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = AuthUtil.getLoggedInUser(request);
        if (user == null || !user.isAdmin()) {
            response.sendRedirect("login.jsp?error=Admin login required.");
            return;
        }

        try {
            List<FoodItem> items = FoodItemDAO.getAll();
            request.setAttribute("items", items);
            request.getRequestDispatcher("/admin.jsp").forward(request, response);
        } catch (SQLException ex) {
            request.setAttribute("error", "Unable to load admin page: " + ex.getMessage());
            request.getRequestDispatcher("/admin.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = AuthUtil.getLoggedInUser(request);
        if (user == null || !user.isAdmin()) {
            response.sendRedirect("login.jsp?error=Admin login required.");
            return;
        }

        String action = request.getParameter("action");

        try {
            if ("add".equalsIgnoreCase(action)) {
                String name = request.getParameter("name");
                double price = Double.parseDouble(request.getParameter("price"));
                if (name != null && !name.isBlank()) {
                    FoodItemDAO.addItem(name.trim(), price);
                }
            } else if ("remove".equalsIgnoreCase(action)) {
                int id = Integer.parseInt(request.getParameter("id"));
                FoodItemDAO.removeItem(id);
            }
        } catch (Exception ex) {
            response.sendRedirect("admin.jsp?error=" + ex.getMessage().replace(" ", "%20"));
            return;
        }

        response.sendRedirect(request.getContextPath() + "/admin");
    }
}
