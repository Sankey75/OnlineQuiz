package com.example.quiz;


import java.io.*;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/Login")
public class Login extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Database connection parameters - update these according to your database
    private static final String DB_URL = "jdbc:mysql://localhost:3306/register";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "root";
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");
        
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            // Load MySQL JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Establish database connection
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            
            // Prepare SQL query based on role
            String sql = "";
            if ("admin".equals(role)) {
                sql = "SELECT * FROM admin_users WHERE username = ? AND password = ?";
            } else {
                sql = "SELECT * FROM users WHERE username = ? AND password = ?";
            }
            
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setString(2, password); // In production, use hashed passwords
            
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
                HttpSession session = request.getSession();
                session.setAttribute("username", username);
                session.setAttribute("role", role);
                session.setAttribute("user_id", rs.getInt("id"));
                
                // Redirect based on role
                if ("admin".equals(role)) {
                    response.sendRedirect(request.getContextPath() + "/Admin.jsp");
                } else {
                    response.sendRedirect(request.getContextPath() + "/User.jsp");
                }
            } else {
                // Login failed
                String errorMessage = "Invalid username or password!";
                response.sendRedirect(request.getContextPath() + "/Login.jsp?error=" + java.net.URLEncoder.encode(errorMessage, "UTF-8"));
            }
            
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            response.sendRedirect("Login.jsp?error=Database driver not found");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("Login.jsp?error=Database error occurred");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("Login.jsp?error=An unexpected error occurred");
        } finally {
            // Close resources
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Redirect GET requests to Login page
        response.sendRedirect(request.getContextPath() + "/Login.jsp");
    }
}