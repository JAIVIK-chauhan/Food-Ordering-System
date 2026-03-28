package servlet;

import java.io.IOException;
import java.sql.SQLException;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || email.isBlank() || password == null || password.isBlank()) {
            response.sendRedirect("login.jsp?error=Email and password are required.");
            return;
        }

        try {
            User user = UserDAO.login(email.trim(), password.trim());
            if (user == null) {
                response.sendRedirect("login.jsp?error=Invalid login credentials.");
                return;
            }

            HttpSession session = request.getSession();
            session.setAttribute("currentUser", user);

            if (user.isAdmin()) {
                response.sendRedirect(request.getContextPath() + "/admin");
                return;
            }
            response.sendRedirect(request.getContextPath() + "/menu");
        } catch (SQLException ex) {
            request.setAttribute("error", "Login failed: " + ex.getMessage());
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
}
