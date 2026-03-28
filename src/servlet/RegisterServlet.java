package servlet;

import java.io.IOException;
import java.sql.SQLException;

import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (name == null || name.isBlank()
                || email == null || email.isBlank()
                || password == null || password.isBlank()) {
            response.sendRedirect("register.jsp?error=All fields are required.");
            return;
        }

        try {
            UserDAO.register(name.trim(), email.trim(), password.trim());
            response.sendRedirect("login.jsp?message=Registration successful. Please login.");
        } catch (SQLException ex) {
            response.sendRedirect("register.jsp?error=" + ex.getMessage().replace(" ", "%20"));
        }
    }
}
