package com.example.quiz;

import java.io.*;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DatabaseTest")
public class DatabaseTestServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Database connection parameters
    private static final String DB_URL = "jdbc:mysql://localhost:3306/register";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "root";
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();
        
        out.println("<!DOCTYPE html>");
        out.println("<html><head><title>Database Test Results</title>");
        out.println("<style>");
        out.println("body { font-family: Arial, sans-serif; margin: 40px; background: #f5f5f5; }");
        out.println(".container { background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }");
        out.println(".success { color: #28a745; background: #d4edda; padding: 10px; border-radius: 5px; margin: 10px 0; }");
        out.println(".error { color: #dc3545; background: #f8d7da; padding: 10px; border-radius: 5px; margin: 10px 0; }");
        out.println(".info { color: #17a2b8; background: #d1ecf1; padding: 10px; border-radius: 5px; margin: 10px 0; }");
        out.println("table { width: 100%; border-collapse: collapse; margin: 20px 0; }");
        out.println("th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }");
        out.println("th { background-color: #f2f2f2; }");
        out.println("</style></head><body>");
        out.println("<div class='container'>");
        out.println("<h1>IQBlaze Database Test Results</h1>");
        
        // Test 1: Database Connection
        out.println("<h2>1. Database Connection Test</h2>");
        Connection conn = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            out.println("<div class='success'>✓ MySQL JDBC Driver loaded successfully</div>");
            
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            out.println("<div class='success'>✓ Database connection established successfully</div>");
            out.println("<div class='info'>Database URL: " + DB_URL + "</div>");
            
        } catch (ClassNotFoundException e) {
            out.println("<div class='error'>✗ MySQL JDBC Driver not found: " + e.getMessage() + "</div>");
            out.println("<div class='info'>Make sure mysql-connector-java is in your classpath</div>");
        } catch (SQLException e) {
            out.println("<div class='error'>✗ Database connection failed: " + e.getMessage() + "</div>");
            out.println("<div class='info'>Check if MySQL server is running and database 'register' exists</div>");
        }
        
        if (conn != null) {
            // Test 2: Check if tables exist
            out.println("<h2>2. Database Tables Test</h2>");
            String[] tables = {"users", "admin_users", "questions", "quiz_attempts", "quiz_responses"};
            
            try {
                DatabaseMetaData metaData = conn.getMetaData();
                
                for (String tableName : tables) {
                    ResultSet rs = metaData.getTables(null, null, tableName, new String[]{"TABLE"});
                    if (rs.next()) {
                        out.println("<div class='success'>✓ Table '" + tableName + "' exists</div>");
                        
                        // Show table structure
                        ResultSet columns = metaData.getColumns(null, null, tableName, null);
                        out.println("<table>");
                        out.println("<tr><th>Column Name</th><th>Data Type</th><th>Nullable</th></tr>");
                        while (columns.next()) {
                            out.println("<tr>");
                            out.println("<td>" + columns.getString("COLUMN_NAME") + "</td>");
                            out.println("<td>" + columns.getString("TYPE_NAME") + "(" + columns.getInt("COLUMN_SIZE") + ")</td>");
                            out.println("<td>" + (columns.getInt("NULLABLE") == 1 ? "YES" : "NO") + "</td>");
                            out.println("</tr>");
                        }
                        out.println("</table>");
                        columns.close();
                    } else {
                        out.println("<div class='error'>✗ Table '" + tableName + "' does not exist</div>");
                    }
                    rs.close();
                }
                
            } catch (SQLException e) {
                out.println("<div class='error'>✗ Error checking tables: " + e.getMessage() + "</div>");
            }
            
            // Test 3: Test Insert Operation
            out.println("<h2>3. Insert Operation Test</h2>");
            try {
                String testSql = "INSERT INTO users (username, password, created_at, score, is_active) VALUES (?, ?, NOW(), 0, 1)";
                PreparedStatement pstmt = conn.prepareStatement(testSql);
                pstmt.setString(1, "test_user_" + System.currentTimeMillis());
                pstmt.setString(2, "test_password");
                
                int rowsAffected = pstmt.executeUpdate();
                if (rowsAffected > 0) {
                    out.println("<div class='success'>✓ Test insert operation successful</div>");
                } else {
                    out.println("<div class='error'>✗ Test insert operation failed - no rows affected</div>");
                }
                pstmt.close();
                
            } catch (SQLException e) {
                out.println("<div class='error'>✗ Test insert operation failed: " + e.getMessage() + "</div>");
            }
            
            // Test 4: Show existing data
            out.println("<h2>4. Existing Data</h2>");
            try {
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery("SELECT COUNT(*) as count FROM users");
                if (rs.next()) {
                    out.println("<div class='info'>Users table contains " + rs.getInt("count") + " records</div>");
                }
                rs.close();
                
                rs = stmt.executeQuery("SELECT COUNT(*) as count FROM admin_users");
                if (rs.next()) {
                    out.println("<div class='info'>Admin_users table contains " + rs.getInt("count") + " records</div>");
                }
                rs.close();
                stmt.close();
                
            } catch (SQLException e) {
                out.println("<div class='error'>✗ Error counting records: " + e.getMessage() + "</div>");
            }
            
            try {
                conn.close();
                out.println("<div class='success'>✓ Database connection closed successfully</div>");
            } catch (SQLException e) {
                out.println("<div class='error'>✗ Error closing connection: " + e.getMessage() + "</div>");
            }
        }
        
        out.println("<h2>5. Recommendations</h2>");
        out.println("<div class='info'>");
        out.println("<strong>If you see errors above:</strong><br>");
        out.println("1. Make sure MySQL server is running<br>");
        out.println("2. Create database 'register' if it doesn't exist<br>");
        out.println("3. Run the database_setup.sql script to create tables<br>");
        out.println("4. Check MySQL username/password (currently: root/root)<br>");
        out.println("5. Ensure MySQL JDBC driver is in your classpath");
        out.println("</div>");
        
        out.println("<br><a href='Register.jsp'>← Back to Registration</a>");
        out.println("</div></body></html>");
    }
}
