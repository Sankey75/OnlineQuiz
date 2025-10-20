<%@ page session="true" %>
<%
   String username = (String) session.getAttribute("username");
   String role = (String) session.getAttribute("role");
   if(username == null || !"user".equals(role)){
       response.sendRedirect("Login.jsp");
       return;
   }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Dashboard - IQBlaze</title>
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
        }
        
        .container {
            width: 90%;
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        
        /* Header Styles */
        header {
            background: rgba(0, 0, 0, 0.7);
            backdrop-filter: blur(10px);
            padding: 15px 0;
            position: sticky;
            top: 0;
            z-index: 1000;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        }
        
        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .logo {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--light);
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
        
        .user-info {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .welcome-text {
            color: var(--light);
            font-weight: 500;
        }
        
        .logout-btn {
            background: var(--danger);
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 5px;
            cursor: pointer;
            transition: var(--transition);
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }
        
        .logout-btn:hover {
            background: #c5303e;
            transform: translateY(-2px);
        }
        
        /* Dashboard Content */
        .dashboard {
            padding: 40px 0;
        }
        
        .dashboard-title {
            text-align: center;
            font-size: 2.5rem;
            margin-bottom: 40px;
            background: linear-gradient(to right, var(--primary), var(--accent));
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
            margin-bottom: 40px;
        }
        
        .dashboard-card {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 15px;
            padding: 30px;
            text-align: center;
            transition: var(--transition);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .dashboard-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
        }
        
        .card-icon {
            font-size: 3rem;
            margin-bottom: 20px;
            color: var(--success);
        }
        
        .card-title {
            font-size: 1.5rem;
            margin-bottom: 15px;
            color: var(--light);
        }
        
        .card-description {
            color: #b8b8b8;
            margin-bottom: 20px;
        }
        
        .card-btn {
            background: var(--primary);
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 25px;
            cursor: pointer;
            transition: var(--transition);
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            font-weight: 600;
        }
        
        .card-btn:hover {
            background: var(--secondary);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 107, 53, 0.4);
        }
        
        .card-btn.accent {
            background: var(--accent);
        }
        
        .card-btn.accent:hover {
            background: #00a5d6;
            box-shadow: 0 5px 15px rgba(0, 201, 255, 0.4);
        }
        
        /* Quick Stats */
        .quick-stats {
            display: flex;
            justify-content: space-around;
            flex-wrap: wrap;
            margin: 40px 0;
            background: rgba(255, 255, 255, 0.05);
            border-radius: 15px;
            padding: 30px 20px;
        }
        
        .stat-item {
            text-align: center;
            padding: 15px;
        }
        
        .stat-number {
            font-size: 2.5rem;
            font-weight: 700;
            background: linear-gradient(to right, var(--primary), var(--accent));
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
            display: block;
        }
        
        .stat-label {
            font-size: 1rem;
            color: #b8b8b8;
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                gap: 15px;
            }
            
            .user-info {
                flex-direction: column;
                gap: 10px;
            }
            
            .dashboard-title {
                font-size: 2rem;
            }
            
            .quick-stats {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <header>
        <div class="container header-content">
            <div class="logo">
                <i class="fas fa-bolt"></i>
                <span class="logo-text">IQBlaze</span>
            </div>
            <div class="user-info">
                <span class="welcome-text">Welcome, <%= username %>!</span>
                <a href="javascript:logout()" class="logout-btn">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </div>
    </header>

    <div class="container">
        <div class="dashboard">
            <h1 class="dashboard-title">User Dashboard</h1>
            
            <div class="quick-stats">
                <div class="stat-item">
                    <span class="stat-number">0</span>
                    <span class="stat-label">Quizzes Taken</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">0</span>
                    <span class="stat-label">Best Score</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">0</span>
                    <span class="stat-label">Average Score</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number">Beginner</span>
                    <span class="stat-label">Level</span>
                </div>
            </div>
            
            <div class="dashboard-grid">
                <div class="dashboard-card">
                    <div class="card-icon">
                        <i class="fas fa-play-circle"></i>
                    </div>
                    <h3 class="card-title">Take a Quiz</h3>
                    <p class="card-description">Challenge yourself with our interactive quizzes and test your knowledge across various topics.</p>
                    <a href="Quiz" class="card-btn">
                        <i class="fas fa-play"></i> Start Quiz
                    </a>
                </div>
                
                <div class="dashboard-card">
                    <div class="card-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <h3 class="card-title">View Results</h3>
                    <p class="card-description">Check your quiz results, track your progress, and see how you're improving over time.</p>
                    <a href="Result.jsp" class="card-btn accent">
                        <i class="fas fa-chart-bar"></i> View Results
                    </a>
                </div>
                
                <div class="dashboard-card">
                    <div class="card-icon">
                        <i class="fas fa-trophy"></i>
                    </div>
                    <h3 class="card-title">Leaderboard</h3>
                    <p class="card-description">See how you rank against other users and compete for the top positions.</p>
                    <a href="Leaderboard.jsp" class="card-btn">
                        <i class="fas fa-medal"></i> View Rankings
                    </a>
                </div>
                
                <div class="dashboard-card">
                    <div class="card-icon">
                        <i class="fas fa-user-cog"></i>
                    </div>
                    <h3 class="card-title">Profile Settings</h3>
                    <p class="card-description">Update your profile information, change password, and customize your preferences.</p>
                    <a href="ProfileSettings.jsp" class="card-btn accent">
                        <i class="fas fa-cog"></i> Settings
                    </a>
                </div>
                
                <div class="dashboard-card">
                    <div class="card-icon">
                        <i class="fas fa-info-circle"></i>
                    </div>
                    <h3 class="card-title">About IQBlaze</h3>
                    <p class="card-description">Learn more about our platform, features, and how to make the most of your experience.</p>
                    <a href="AboutUs.jsp" class="card-btn">
                        <i class="fas fa-info"></i> Learn More
                    </a>
                </div>
                
                <div class="dashboard-card">
                    <div class="card-icon">
                        <i class="fas fa-home"></i>
                    </div>
                    <h3 class="card-title">Back to Home</h3>
                    <p class="card-description">Return to the main homepage to explore all available features and options.</p>
                    <a href="Index.jsp" class="card-btn accent">
                        <i class="fas fa-home"></i> Go Home
                    </a>
                </div>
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
