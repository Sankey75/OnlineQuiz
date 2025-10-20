<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Quiz Test</title>
</head>
<body>
    <h1>Quiz Test Page</h1>
    <p>Session ID: <%= session.getId() %></p>
    <p>Username: <%= session.getAttribute("username") %></p>
    <p>Role: <%= session.getAttribute("role") %></p>
    <p>User ID: <%= session.getAttribute("user_id") %></p>
    
    <% 
        // Test session functionality
        session.setAttribute("testScore", 5);
        Integer testScore = (Integer) session.getAttribute("testScore");
    %>
    <p>Test Score: <%= testScore %></p>
    
    <a href="Quiz.jsp">Go to Quiz</a>
</body>
</html>
