package com.example.quiz;

import java.io.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/UserDashboard")
public class UserDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check if user is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect(request.getContextPath() + "/Login.jsp");
            return;
        }
        
        String username = (String) session.getAttribute("username");
        String role = (String) session.getAttribute("role");
        
        // Check if user has correct role
        if (!"user".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/Login.jsp");
            return;
        }
        
        // Try to forward to User.jsp
        try {
            request.getRequestDispatcher("/User.jsp").forward(request, response);
        } catch (Exception e) {
            // If forwarding fails, show simple success page
            response.setContentType("text/html");
            PrintWriter out = response.getWriter();
            out.println("<!DOCTYPE html>");
            out.println("<html><head><title>User Dashboard</title></head><body>");
            out.println("<h1>Welcome " + username + "!</h1>");
            out.println("<p>You are successfully logged in as a user.</p>");
            out.println("<p>Error accessing User.jsp: " + e.getMessage() + "</p>");
            out.println("<p><a href='" + request.getContextPath() + "/Quiz'>Take a Quiz</a></p>");
            out.println("<p><a href='" + request.getContextPath() + "/LogoutServlet'>Logout</a></p>");
            out.println("</body></html>");
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}
