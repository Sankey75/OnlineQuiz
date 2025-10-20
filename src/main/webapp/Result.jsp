<%@ page session="true" %>
<%
    // Check if user is logged in
    String username = (String) session.getAttribute("username");
    String role = (String) session.getAttribute("role");
    if (username == null || !"user".equals(role)) {
        response.sendRedirect("Login.jsp");
        return;
    }
    
    // Get quiz score from session
    Integer score = (Integer) session.getAttribute("quizScore");
    if (score == null) {
        score = 0;
    }
    
    // Calculate percentage and grade
    double percentage = (score * 100.0) / 10;
    String grade = "";
    String gradeColor = "";
    String message = "";
    
    if (percentage >= 90) {
        grade = "A+";
        gradeColor = "#4cc9f0";
        message = "Outstanding! You're a quiz master!";
    } else if (percentage >= 80) {
        grade = "A";
        gradeColor = "#00c9ff";
        message = "Excellent work! You really know your stuff!";
    } else if (percentage >= 70) {
        grade = "B";
        gradeColor = "#f8961e";
        message = "Good job! You're on the right track!";
    } else if (percentage >= 60) {
        grade = "C";
        gradeColor = "#ff8e53";
        message = "Not bad! Keep practicing to improve!";
    } else {
        grade = "D";
        gradeColor = "#e63946";
        message = "Don't give up! Practice makes perfect!";
    }
    
    // Clear quiz score from session for next attempt
    session.removeAttribute("quizScore");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quiz Results | IQBlaze</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #ff6b35;
            --secondary: #ff8e53;
            --accent: #00c9ff;
            --light: #f8f9fa;
            --dark: #1a1a2e;
            --success: #4cc9f0;
            --warning: #f8961e;
            --danger: #e63946;
            --gray: #6c757d;
            --transition: all 0.3s ease;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 100%);
            color: var(--light);
            min-height: 100vh;
            line-height: 1.6;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .container {
            width: 90%;
            max-width: 600px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .result-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 25px;
            padding: 50px;
            text-align: center;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .logo {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 30px;
        }
        
        .logo i {
            color: var(--accent);
            animation: blaze 2s infinite alternate;
        }
        
        @keyframes blaze {
            0% { transform: scale(1); color: var(--accent); }
            100% { transform: scale(1.1); color: var(--primary); text-shadow: 0 0 10px var(--primary); }
        }
        
        .logo-text {
            background: linear-gradient(to right, var(--primary), var(--accent));
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
            font-weight: 800;
        }
        
        .result-title {
            font-size: 2rem;
            margin-bottom: 20px;
            color: var(--light);
        }
        
        .score-display {
            font-size: 4rem;
            font-weight: 800;
            margin: 30px 0;
            color: <%= gradeColor %>;
            text-shadow: 0 0 20px <%= gradeColor %>50;
        }
        
        .grade-badge {
            display: inline-block;
            background: <%= gradeColor %>;
            color: white;
            padding: 15px 30px;
            border-radius: 50px;
            font-size: 2rem;
            font-weight: 700;
            margin: 20px 0;
            box-shadow: 0 5px 20px <%= gradeColor %>40;
        }
        
        .percentage {
            font-size: 1.5rem;
            margin: 20px 0;
            color: var(--light);
        }
        
        .message {
            font-size: 1.2rem;
            margin: 30px 0;
            color: var(--light);
            font-style: italic;
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 20px;
            margin: 40px 0;
        }
        
        .stat-item {
            background: rgba(255, 255, 255, 0.1);
            padding: 20px;
            border-radius: 15px;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .stat-value {
            font-size: 2rem;
            font-weight: 700;
            color: var(--accent);
            display: block;
        }
        
        .stat-label {
            font-size: 0.9rem;
            color: var(--gray);
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        .actions {
            display: flex;
            gap: 20px;
            justify-content: center;
            flex-wrap: wrap;
            margin-top: 40px;
        }
        
        .btn {
            padding: 15px 30px;
            border-radius: 50px;
            border: none;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
            font-size: 1rem;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: white;
            box-shadow: 0 4px 15px rgba(255, 107, 53, 0.3);
        }
        
        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(255, 107, 53, 0.4);
        }
        
        .btn-outline {
            background: transparent;
            color: var(--light);
            border: 2px solid var(--light);
        }
        
        .btn-outline:hover {
            background: var(--light);
            color: var(--dark);
            transform: translateY(-2px);
        }
        
        .btn-accent {
            background: var(--accent);
            color: white;
            box-shadow: 0 4px 15px rgba(0, 201, 255, 0.3);
        }
        
        .btn-accent:hover {
            background: #00a5d6;
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(0, 201, 255, 0.4);
        }
        
        .celebration {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            overflow: hidden;
        }
        
        .confetti {
            position: absolute;
            width: 10px;
            height: 10px;
            background: var(--primary);
            animation: confetti-fall 3s linear infinite;
        }
        
        .confetti:nth-child(2n) { background: var(--accent); }
        .confetti:nth-child(3n) { background: var(--success); }
        .confetti:nth-child(4n) { background: var(--warning); }
        
        @keyframes confetti-fall {
            0% {
                transform: translateY(-100vh) rotate(0deg);
                opacity: 1;
            }
            100% {
                transform: translateY(100vh) rotate(720deg);
                opacity: 0;
            }
        }
        
        .user-info {
            background: rgba(255, 255, 255, 0.1);
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 30px;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .username {
            font-size: 1.2rem;
            font-weight: 600;
            color: var(--accent);
        }
    </style>
</head>
<body>
    <% if (percentage >= 80) { %>
    <div class="celebration">
        <div class="confetti" style="left: 10%; animation-delay: 0s;"></div>
        <div class="confetti" style="left: 20%; animation-delay: 0.5s;"></div>
        <div class="confetti" style="left: 30%; animation-delay: 1s;"></div>
        <div class="confetti" style="left: 40%; animation-delay: 1.5s;"></div>
        <div class="confetti" style="left: 50%; animation-delay: 2s;"></div>
        <div class="confetti" style="left: 60%; animation-delay: 0.3s;"></div>
        <div class="confetti" style="left: 70%; animation-delay: 0.8s;"></div>
        <div class="confetti" style="left: 80%; animation-delay: 1.3s;"></div>
        <div class="confetti" style="left: 90%; animation-delay: 1.8s;"></div>
    </div>
    <% } %>
    
    <div class="container">
        <div class="result-card">
            <div class="logo">
                <i class="fas fa-bolt"></i>
                <span class="logo-text">IQBlaze</span>
            </div>
            
            <div class="user-info">
                <div class="username">
                    <i class="fas fa-user"></i> <%= username %>
                </div>
            </div>
            
            <h1 class="result-title">
                <i class="fas fa-trophy"></i> Quiz Complete!
            </h1>
            
            <div class="score-display">
                <%= score %>/10
            </div>
            
            <div class="grade-badge">
                Grade: <%= grade %>
            </div>
            
            <div class="percentage">
                <%= String.format("%.1f", percentage) %>%
            </div>
            
            <div class="message">
                <%= message %>
            </div>
            
            <div class="stats-grid">
                <div class="stat-item">
                    <span class="stat-value"><%= score %></span>
                    <span class="stat-label">Correct</span>
                </div>
                <div class="stat-item">
                    <span class="stat-value"><%= (10 - score) %></span>
                    <span class="stat-label">Incorrect</span>
                </div>
                <div class="stat-item">
                    <span class="stat-value">10</span>
                    <span class="stat-label">Total</span>
                </div>
                <div class="stat-item">
                    <span class="stat-value"><%= grade %></span>
                    <span class="stat-label">Grade</span>
                </div>
            </div>
            
            <div class="actions">
                <a href="Quiz.jsp" class="btn btn-primary">
                    <i class="fas fa-redo"></i> Take Quiz Again
                </a>
                <a href="Leaderboard.jsp" class="btn btn-accent">
                    <i class="fas fa-medal"></i> View Leaderboard
                </a>
                <a href="User.jsp" class="btn btn-outline">
                    <i class="fas fa-home"></i> Dashboard
                </a>
                <a href="javascript:logout()" class="btn btn-outline">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </div>
    </div>
    
    <script>
        function logout() {
            if (confirm('Are you sure you want to logout?')) {
                // Clear any client-side data
                if (typeof(Storage) !== "undefined") {
                    sessionStorage.clear();
                    localStorage.removeItem('userSession');
                }
                // Redirect to Index.jsp (homepage)
                window.location.href = 'Index.jsp';
            }
        }
    </script>
</body>
</html>
