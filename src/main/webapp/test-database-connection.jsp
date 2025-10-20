<%@ page import="java.sql.*" %>
<%@ page import="com.example.quiz.DBUtil" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Database Connection Test - IQBlaze</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 100%);
            color: #e0f8ff;
            min-height: 100vh;
            padding: 20px;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: rgba(16, 18, 40, 0.7);
            border-radius: 15px;
            padding: 30px;
            border: 1px solid rgba(0, 243, 255, 0.2);
            backdrop-filter: blur(10px);
        }
        
        h1 {
            text-align: center;
            color: #00f3ff;
            margin-bottom: 30px;
            font-size: 2.5rem;
        }
        
        .test-section {
            margin-bottom: 30px;
            padding: 20px;
            background: rgba(0, 0, 0, 0.3);
            border-radius: 10px;
            border-left: 4px solid #00f3ff;
        }
        
        .success {
            color: #00ff88;
            border-left-color: #00ff88;
        }
        
        .error {
            color: #ff4444;
            border-left-color: #ff4444;
        }
        
        .warning {
            color: #ffaa00;
            border-left-color: #ffaa00;
        }
        
        .info {
            color: #00c9ff;
            border-left-color: #00c9ff;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
            background: rgba(0, 0, 0, 0.2);
            border-radius: 8px;
            overflow: hidden;
        }
        
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid rgba(0, 243, 255, 0.1);
        }
        
        th {
            background: rgba(0, 243, 255, 0.2);
            font-weight: 600;
        }
        
        .btn {
            display: inline-block;
            padding: 10px 20px;
            background: linear-gradient(45deg, #00f3ff, #b967ff);
            color: #1a1a2e;
            text-decoration: none;
            border-radius: 25px;
            font-weight: 600;
            margin: 10px 5px;
            transition: all 0.3s ease;
        }
        
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 243, 255, 0.4);
        }
        
        .code {
            background: rgba(0, 0, 0, 0.5);
            padding: 10px;
            border-radius: 5px;
            font-family: 'Courier New', monospace;
            margin: 10px 0;
            border: 1px solid rgba(0, 243, 255, 0.3);
        }
    </style>
</head>
<body>
    <div class="container">
        <h1><i class="fas fa-database"></i> IQBlaze Database Connection Test</h1>
        
        <%
            boolean connectionSuccess = false;
            String connectionError = "";
            int questionCount = 0;
            int userCount = 0;
            int adminCount = 0;
        %>
        
        <!-- Database Connection Test -->
        <div class="test-section">
            <h2><i class="fas fa-plug"></i> Database Connection Test</h2>
            <%
                try {
                    Connection conn = DBUtil.getConnection();
                    connectionSuccess = true;
                    out.println("<p class='success'><i class='fas fa-check-circle'></i> ✅ Database connection successful!</p>");
                    out.println("<p class='info'>Database URL: jdbc:mysql://localhost:3306/register</p>");
                    out.println("<p class='info'>Connection established at: " + new java.util.Date() + "</p>");
                    conn.close();
                } catch(Exception e) {
                    connectionError = e.getMessage();
                    out.println("<p class='error'><i class='fas fa-times-circle'></i> ❌ Database connection failed!</p>");
                    out.println("<p class='error'>Error: " + e.getMessage() + "</p>");
                }
            %>
        </div>
        
        <% if(connectionSuccess) { %>
        
        <!-- Table Structure Test -->
        <div class="test-section success">
            <h2><i class="fas fa-table"></i> Database Tables Structure</h2>
            <%
                try {
                    Connection conn = DBUtil.getConnection();
                    
                    // Check questions table
                    String sql = "DESCRIBE questions";
                    PreparedStatement pstmt = conn.prepareStatement(sql);
                    ResultSet rs = pstmt.executeQuery();
                    
                    out.println("<h3>Questions Table Structure:</h3>");
                    out.println("<table>");
                    out.println("<tr><th>Field</th><th>Type</th><th>Null</th><th>Key</th><th>Default</th><th>Extra</th></tr>");
                    
                    while(rs.next()) {
                        out.println("<tr>");
                        out.println("<td>" + rs.getString("Field") + "</td>");
                        out.println("<td>" + rs.getString("Type") + "</td>");
                        out.println("<td>" + rs.getString("Null") + "</td>");
                        out.println("<td>" + rs.getString("Key") + "</td>");
                        out.println("<td>" + (rs.getString("Default") != null ? rs.getString("Default") : "NULL") + "</td>");
                        out.println("<td>" + (rs.getString("Extra") != null ? rs.getString("Extra") : "") + "</td>");
                        out.println("</tr>");
                    }
                    out.println("</table>");
                    
                    rs.close();
                    pstmt.close();
                    conn.close();
                    
                } catch(Exception e) {
                    out.println("<p class='error'>Error checking table structure: " + e.getMessage() + "</p>");
                }
            %>
        </div>
        
        <!-- Data Count Test -->
        <div class="test-section info">
            <h2><i class="fas fa-chart-bar"></i> Database Statistics</h2>
            <%
                try {
                    Connection conn = DBUtil.getConnection();
                    
                    // Count questions
                    String sql = "SELECT COUNT(*) as count FROM questions";
                    PreparedStatement pstmt = conn.prepareStatement(sql);
                    ResultSet rs = pstmt.executeQuery();
                    if(rs.next()) {
                        questionCount = rs.getInt("count");
                    }
                    rs.close();
                    pstmt.close();
                    
                    // Count users
                    sql = "SELECT COUNT(*) as count FROM users";
                    pstmt = conn.prepareStatement(sql);
                    rs = pstmt.executeQuery();
                    if(rs.next()) {
                        userCount = rs.getInt("count");
                    }
                    rs.close();
                    pstmt.close();
                    
                    // Count admins
                    sql = "SELECT COUNT(*) as count FROM admin_users";
                    pstmt = conn.prepareStatement(sql);
                    rs = pstmt.executeQuery();
                    if(rs.next()) {
                        adminCount = rs.getInt("count");
                    }
                    rs.close();
                    pstmt.close();
                    
                    out.println("<table>");
                    out.println("<tr><th>Table</th><th>Record Count</th><th>Status</th></tr>");
                    out.println("<tr><td>Questions</td><td>" + questionCount + "</td><td>" + (questionCount > 0 ? "✅ Ready" : "⚠️ Empty") + "</td></tr>");
                    out.println("<tr><td>Users</td><td>" + userCount + "</td><td>" + (userCount > 0 ? "✅ Ready" : "⚠️ Empty") + "</td></tr>");
                    out.println("<tr><td>Admin Users</td><td>" + adminCount + "</td><td>" + (adminCount > 0 ? "✅ Ready" : "⚠️ Empty") + "</td></tr>");
                    out.println("</table>");
                    
                    conn.close();
                    
                } catch(Exception e) {
                    out.println("<p class='error'>Error getting database statistics: " + e.getMessage() + "</p>");
                }
            %>
        </div>
        
        <!-- Sample Questions Display -->
        <% if(questionCount > 0) { %>
        <div class="test-section success">
            <h2><i class="fas fa-question-circle"></i> Sample Questions</h2>
            <%
                try {
                    Connection conn = DBUtil.getConnection();
                    String sql = "SELECT id, question_text, category, difficulty_level, correct_option FROM questions LIMIT 5";
                    PreparedStatement pstmt = conn.prepareStatement(sql);
                    ResultSet rs = pstmt.executeQuery();
                    
                    out.println("<table>");
                    out.println("<tr><th>ID</th><th>Question</th><th>Category</th><th>Difficulty</th><th>Correct Answer</th></tr>");
                    
                    while(rs.next()) {
                        out.println("<tr>");
                        out.println("<td>" + rs.getInt("id") + "</td>");
                        out.println("<td>" + rs.getString("question_text").substring(0, Math.min(50, rs.getString("question_text").length())) + "...</td>");
                        out.println("<td>" + rs.getString("category") + "</td>");
                        out.println("<td>" + rs.getString("difficulty_level") + "</td>");
                        out.println("<td>" + rs.getString("correct_option") + "</td>");
                        out.println("</tr>");
                    }
                    out.println("</table>");
                    
                    rs.close();
                    pstmt.close();
                    conn.close();
                    
                } catch(Exception e) {
                    out.println("<p class='error'>Error displaying sample questions: " + e.getMessage() + "</p>");
                }
            %>
        </div>
        <% } %>
        
        <% } else { %>
        
        <!-- Setup Instructions -->
        <div class="test-section warning">
            <h2><i class="fas fa-exclamation-triangle"></i> Database Setup Required</h2>
            <p>The database connection failed. Please follow these steps:</p>
            
            <h3>1. Start MySQL Server</h3>
            <div class="code">
                # On Windows (if using XAMPP):<br>
                Start XAMPP Control Panel → Start MySQL<br><br>
                
                # On Windows (if using standalone MySQL):<br>
                net start mysql<br><br>
                
                # On Mac/Linux:<br>
                sudo service mysql start
            </div>
            
            <h3>2. Create Database</h3>
            <div class="code">
                mysql -u root -p<br>
                CREATE DATABASE register;<br>
                USE register;
            </div>
            
            <h3>3. Run Database Setup Script</h3>
            <p>Execute the SQL script: <strong>database_setup_complete.sql</strong></p>
            <div class="code">
                mysql -u root -p register < database_setup_complete.sql
            </div>
            
            <h3>4. Verify Connection Settings</h3>
            <p>Check DBUtil.java for correct database credentials:</p>
            <div class="code">
                URL: jdbc:mysql://localhost:3306/register<br>
                Username: root<br>
                Password: root (or your MySQL password)
            </div>
        </div>
        
        <% } %>
        
        <!-- Navigation Links -->
        <div class="test-section">
            <h2><i class="fas fa-link"></i> Quick Navigation</h2>
            <a href="ManageQuestions.jsp" class="btn">
                <i class="fas fa-cogs"></i> Manage Questions
            </a>
            <a href="AddQuestion.jsp" class="btn">
                <i class="fas fa-plus"></i> Add Question
            </a>
            <a href="Admin.jsp" class="btn">
                <i class="fas fa-dashboard"></i> Admin Dashboard
            </a>
            <a href="Index.jsp" class="btn">
                <i class="fas fa-home"></i> Home
            </a>
        </div>
        
        <!-- Connection Summary -->
        <div class="test-section <%= connectionSuccess ? "success" : "error" %>">
            <h2><i class="fas fa-info-circle"></i> Connection Summary</h2>
            <% if(connectionSuccess) { %>
                <p><strong>✅ Status:</strong> Database is ready for ManageQuestions.jsp</p>
                <p><strong>📊 Questions:</strong> <%= questionCount %> questions available</p>
                <p><strong>👥 Users:</strong> <%= userCount %> users registered</p>
                <p><strong>🔧 Admins:</strong> <%= adminCount %> admin accounts</p>
                <p><strong>🎯 Next Step:</strong> Your ManageQuestions.jsp should work perfectly!</p>
            <% } else { %>
                <p><strong>❌ Status:</strong> Database connection failed</p>
                <p><strong>🔧 Action Required:</strong> Follow the setup instructions above</p>
                <p><strong>📝 Error:</strong> <%= connectionError %></p>
            <% } %>
        </div>
    </div>
</body>
</html>
