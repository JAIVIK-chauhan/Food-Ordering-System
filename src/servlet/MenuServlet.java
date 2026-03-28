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

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = AuthUtil.getLoggedInUser(request);
        if (user == null) {
            response.sendRedirect("login.jsp?error=Please login first.");
            return;
        }

        try {
            FoodItemDAO.ensureDefaultMenuItems();
            List<FoodItem> items = FoodItemDAO.getAll();
            request.setAttribute("items", items);
            request.getRequestDispatcher("/menu.jsp").forward(request, response);
        } catch (SQLException ex) {
            request.setAttribute("error", "Unable to load menu: " + ex.getMessage());
            request.getRequestDispatcher("/menu.jsp").forward(request, response);
        }
    }
}
