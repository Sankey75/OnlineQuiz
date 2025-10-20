package com.example.quiz;

import java.io.*;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/Register")
public class Register extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Database connection parameters - update these according to your database
    private static final String DB_URL = "jdbc:mysql://localhost:3306/register";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "root";
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String role = request.getParameter("role");
        
        // Basic validation
        if (username == null || username.trim().isEmpty()) {
            response.sendRedirect("Register.jsp?error=Username is required");
            return;
        }
        
        if (password == null || password.trim().isEmpty()) {
            response.sendRedirect("Register.jsp?error=Password is required");
            return;
        }
        
        if (!password.equals(confirmPassword)) {
            response.sendRedirect("Register.jsp?error=Passwords do not match");
            return;
        }
        
        if (username.length() < 3) {
            response.sendRedirect("Register.jsp?error=Username must be at least 3 characters long");
            return;
        }
        
        if (password.length() < 6) {
            response.sendRedirect("Register.jsp?error=Password must be at least 6 characters long");
            return;
        }
        
        Connection conn = null;
        PreparedStatement pstmtCheck = null;
        PreparedStatement pstmtInsert = null;
        ResultSet rs = null;
        
        try {
            // Load MySQL JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Establish database connection
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            
            // Check if username already exists
            String checkSql = "";
            if ("admin".equals(role)) {
                checkSql = "SELECT * FROM admin_users WHERE username = ?";
            } else {
                checkSql = "SELECT * FROM users WHERE username = ?";
            }
            
            pstmtCheck = conn.prepareStatement(checkSql);
            pstmtCheck.setString(1, username);
            rs = pstmtCheck.executeQuery();
            
            if (rs.next()) {
                // Username already exists
                response.sendRedirect("Register.jsp?error=Username already exists");
                return;
            }
            
            // Insert new user
            String insertSql = "";
            if ("admin".equals(role)) {
                insertSql = "INSERT INTO admin_users (username, password, created_at) VALUES (?, ?, NOW())";
            } else {
                insertSql = "INSERT INTO users (username, password, created_at, score, is_active) VALUES (?, ?, NOW(), 0, 1)";
            }
            
            pstmtInsert = conn.prepareStatement(insertSql);
            pstmtInsert.setString(1, username);
            pstmtInsert.setString(2, password); // In production, hash the password
            int rowsAffected = pstmtInsert.executeUpdate();
            
            if (rowsAffected > 0) {
                // Registration successful
                response.sendRedirect("Login.jsp?success=Registration successful! Please login.");
            } else {
                response.sendRedirect("Register.jsp?error=Registration failed. Please try again.");
            }
            
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            response.sendRedirect("Register.jsp?error=" + java.net.URLEncoder.encode("Database driver not found. Please contact administrator.", "UTF-8"));
        } catch (SQLException e) {
            e.printStackTrace();
            String errorMsg = "Database error: " + e.getMessage();
            if (e.getMessage().contains("Unknown database")) {
                errorMsg = "Database 'register' does not exist. Please run database setup first.";
            } else if (e.getMessage().contains("Table") && e.getMessage().contains("doesn't exist")) {
                errorMsg = "Required database tables are missing. Please run database_setup.sql first.";
            } else if (e.getMessage().contains("Access denied")) {
                errorMsg = "Database access denied. Check username/password configuration.";
            }
            response.sendRedirect("Register.jsp?error=" + java.net.URLEncoder.encode(errorMsg, "UTF-8"));
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("Register.jsp?error=" + java.net.URLEncoder.encode("Unexpected error: " + e.getMessage(), "UTF-8"));
        } finally {
            // Close resources
            try {
                if (rs != null) rs.close();
                if (pstmtCheck != null) pstmtCheck.close();
                if (pstmtInsert != null) pstmtInsert.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Redirect POST requests
        response.sendRedirect("Register.jsp");
    }
}