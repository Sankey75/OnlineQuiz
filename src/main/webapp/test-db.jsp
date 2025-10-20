<%@ page import="java.sql.*" %>
<%@ page import="com.example.quiz.DBUtil" %>
<!DOCTYPE html>
<html>
<head>
    <title>Database Connection Test</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .success { color: green; }
        .error { color: red; }
        .info { color: blue; }
    </style>
</head>
<body>
    <h1>Database Connection Test</h1>
    
    <%
        try {
            // Test basic connection
            Connection conn = DBUtil.getConnection();
            out.println("<p class='success'>✅ Database connection successful!</p>");
            
            // Test questions table
            String sql = "SELECT COUNT(*) as count FROM questions";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            ResultSet rs = pstmt.executeQuery();
            
            if(rs.next()) {
                int count = rs.getInt("count");
                out.println("<p class='info'>📊 Questions table exists with " + count + " records</p>");
            }
            
            // Test table structure
            sql = "DESCRIBE questions";
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();
            
            out.println("<h3>Questions Table Structure:</h3>");
            out.println("<table border='1' style='border-collapse: collapse;'>");
            out.println("<tr><th>Field</th><th>Type</th><th>Null</th><th>Key</th><th>Default</th><th>Extra</th></tr>");
            
            while(rs.next()) {
                out.println("<tr>");
                out.println("<td>" + rs.getString("Field") + "</td>");
                out.println("<td>" + rs.getString("Type") + "</td>");
                out.println("<td>" + rs.getString("Null") + "</td>");
                out.println("<td>" + rs.getString("Key") + "</td>");
                out.println("<td>" + rs.getString("Default") + "</td>");
                out.println("<td>" + rs.getString("Extra") + "</td>");
                out.println("</tr>");
            }
            out.println("</table>");
            
            // Sample data
            sql = "SELECT * FROM questions LIMIT 3";
            pstmt = conn.prepareStatement(sql);
            rs = pstmt.executeQuery();
            
            out.println("<h3>Sample Questions:</h3>");
            while(rs.next()) {
                out.println("<p><strong>ID:</strong> " + rs.getInt("id") + "<br>");
                out.println("<strong>Question:</strong> " + rs.getString("question_text") + "<br>");
                out.println("<strong>Correct Option:</strong> " + rs.getString("correct_option") + "</p><hr>");
            }
            
            rs.close();
            pstmt.close();
            conn.close();
            
        } catch(Exception e) {
            out.println("<p class='error'>❌ Database connection failed!</p>");
            out.println("<p class='error'>Error: " + e.getMessage() + "</p>");
            e.printStackTrace();
        }
    %>
    
    <p><a href="ManageQuestions.jsp">← Back to Manage Questions</a></p>
</body>
</html>
