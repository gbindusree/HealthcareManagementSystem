package com.healthcare.servlet;

import com.healthcare.dao.UserDAO;
import com.healthcare.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        User user = UserDAO.validateUser(username, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            switch (user.getRole().toUpperCase()) {
                case "ADMIN":
                    response.sendRedirect("adminDashboard.jsp");
                    break;
                case "DOCTOR":
                    response.sendRedirect("doctorDashboard.jsp");
                    break;
                case "PATIENT":
                    response.sendRedirect("patientDashboard.jsp");
                    break;
                default:
                    request.setAttribute("error", "Unknown role");
                    request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        } else {
            request.setAttribute("error", "Invalid username or password");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
