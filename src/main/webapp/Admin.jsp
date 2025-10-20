<%@ page session="true" %>
<%
   String role = (String) session.getAttribute("role");
   if(role == null || !"admin".equals(role)){
       response.sendRedirect("Login.jsp");
       return;
   }
   
   // Sample data for dashboard (replace with actual data from your system)
   int totalQuestions = 45;
   int totalUsers = 128;
   int quizzesTaken = 342;
   double averageScore = 72.5;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Panel - IQBlaze</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Orbitron', 'Segoe UI', sans-serif;
        }
        
        :root {
            --primary: #00f3ff;
            --secondary: #b967ff;
            --accent: #ff2e8b;
            --dark: #0a0a1a;
            --darker: #050510;
            --light: #e0f8ff;
            --card-bg: rgba(16, 18, 40, 0.7);
            --glow: 0 0 15px var(--primary);
        }
        
        body {
            background: linear-gradient(135deg, var(--darker) 0%, var(--dark) 100%);
            color: var(--light);
            min-height: 100vh;
            overflow-x: hidden;
            position: relative;
        }
        
        body::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: 
                radial-gradient(circle at 20% 80%, rgba(0, 243, 255, 0.1) 0%, transparent 50%),
                radial-gradient(circle at 80% 20%, rgba(185, 103, 255, 0.1) 0%, transparent 50%),
                radial-gradient(circle at 40% 40%, rgba(255, 46, 139, 0.05) 0%, transparent 50%);
            z-index: -1;
        }
        
        .grid-lines {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: 
                linear-gradient(rgba(0, 243, 255, 0.1) 1px, transparent 1px),
                linear-gradient(90deg, rgba(0, 243, 255, 0.1) 1px, transparent 1px);
            background-size: 50px 50px;
            z-index: -1;
            opacity: 0.3;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 30px;
            position: relative;
            z-index: 1;
        }
        
        .header {
            text-align: center;
            margin-bottom: 40px;
            padding: 20px;
            border-bottom: 1px solid rgba(0, 243, 255, 0.3);
            position: relative;
        }
        
        .header h1 {
            font-size: 3rem;
            font-weight: 700;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            text-shadow: var(--glow);
            margin-bottom: 10px;
            letter-spacing: 2px;
        }
        
        .header p {
            font-size: 1.2rem;
            opacity: 0.8;
            margin-bottom: 20px;
        }
        
        .admin-badge {
            display: inline-block;
            background: rgba(255, 46, 139, 0.2);
            color: var(--accent);
            border: 1px solid var(--accent);
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 0.9rem;
            margin-top: 10px;
        }
        
        .user-info {
            position: absolute;
            top: 20px;
            right: 20px;
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .user-badge {
            background: var(--card-bg);
            padding: 8px 15px;
            border-radius: 20px;
            border: 1px solid rgba(0, 243, 255, 0.3);
            gap: 8px;
        }
        
        .user-badge::before {
            content: '\f007';
            font-family: 'Font Awesome 6 Free';
            font-weight: 900;
            font-size: 1.2rem;
        }
        
        .logout-btn {
            background: rgba(255, 46, 139, 0.2);
            color: var(--accent);
            border: 1px solid var(--accent);
            padding: 8px 15px;
            border-radius: 20px;
            text-decoration: none;
            font-size: 0.9rem;
            transition: all 0.3s;
        }
        
        .logout-btn:hover {
            background: var(--accent);
            color: var(--dark);
            box-shadow: 0 0 15px var(--accent);
        }
        
        .dashboard-stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }
        
        .stat-card {
            background: var(--card-bg);
            border-radius: 15px;
            padding: 25px;
            border: 1px solid rgba(0, 243, 255, 0.2);
            backdrop-filter: blur(10px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            position: relative;
            overflow: hidden;
            transition: transform 0.3s;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
        }
        
        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
        }
        
        .stat-icon {
            font-size: 2.5rem;
            margin-bottom: 15px;
            opacity: 0.8;
        }
        
        .stat-value {
            font-size: 2.2rem;
            font-weight: bold;
            margin-bottom: 5px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
        }
        
        .stat-label {
            font-size: 1rem;
            opacity: 0.7;
        }
        
        .admin-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }
        
        .action-card {
            background: var(--card-bg);
            border-radius: 15px;
            padding: 30px;
            border: 1px solid rgba(0, 243, 255, 0.2);
            backdrop-filter: blur(10px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            position: relative;
            overflow: hidden;
            transition: all 0.3s;
        }
        
        .action-card:hover {
            border-color: var(--primary);
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0, 243, 255, 0.2);
        }
        
        .action-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
        }
        
        .action-icon {
            font-size: 3rem;
            margin-bottom: 20px;
            opacity: 0.8;
        }
        
        .action-title {
            font-size: 1.5rem;
            margin-bottom: 10px;
            color: var(--primary);
        }
        
        .action-description {
            margin-bottom: 20px;
            opacity: 0.8;
            line-height: 1.5;
        }
        
        .action-btn {
            display: inline-block;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: var(--dark);
            border: none;
            padding: 10px 20px;
            font-size: 1rem;
            font-weight: bold;
            border-radius: 25px;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            text-align: center;
            position: relative;
            z-index: 10;
            pointer-events: auto;
        }
        
        .action-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 243, 255, 0.4);
        }
        
        .recent-activity {
            background: var(--card-bg);
            border-radius: 15px;
            padding: 30px;
            border: 1px solid rgba(0, 243, 255, 0.2);
            backdrop-filter: blur(10px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            position: relative;
            margin-bottom: 30px;
        }
        
        .recent-activity::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
        }
        
        .section-title {
            font-size: 1.8rem;
            margin-bottom: 20px;
            color: var(--primary);
            border-bottom: 1px solid rgba(0, 243, 255, 0.3);
            padding-bottom: 10px;
        }
        
        .activity-list {
            list-style: none;
        }
        
        .activity-item {
            padding: 15px 0;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            display: flex;
            align-items: center;
        }
        
        .activity-item:last-child {
            border-bottom: none;
        }
        
        .activity-icon {
            margin-right: 15px;
            font-size: 1.2rem;
            opacity: 0.7;
        }
        
        .activity-text {
            flex: 1;
        }
        
        .activity-time {
            opacity: 0.6;
            font-size: 0.9rem;
        }
        
        .floating-elements {
            position: fixed;
            width: 100%;
            height: 100%;
            top: 0;
            left: 0;
            pointer-events: none;
            z-index: -1;
        }
        
        .floating-element {
            position: absolute;
            width: 10px;
            height: 10px;
            background: var(--primary);
            border-radius: 50%;
            opacity: 0.5;
            animation: float 15s infinite linear;
        }
        
        .floating-element:nth-child(2) {
            background: var(--secondary);
            width: 15px;
            height: 15px;
            animation-duration: 20s;
            animation-delay: 2s;
            top: 20%;
            left: 80%;
        }
        
        .floating-element:nth-child(3) {
            background: var(--accent);
            width: 8px;
            height: 8px;
            animation-duration: 25s;
            animation-delay: 5s;
            top: 70%;
            left: 10%;
        }
        
        @keyframes float {
            0% { transform: translate(0, 0) rotate(0deg); }
            25% { transform: translate(100px, 100px) rotate(90deg); }
            50% { transform: translate(200px, 0) rotate(180deg); }
            75% { transform: translate(100px, -100px) rotate(270deg); }
            100% { transform: translate(0, 0) rotate(360deg); }
        }
        
        @media (max-width: 768px) {
            .container {
                padding: 15px;
            }
            
            .header h1 {
                font-size: 2.2rem;
            }
            
            .user-info {
                position: static;
                justify-content: center;
                margin-bottom: 20px;
            }
            
            .dashboard-stats, .admin-actions {
                grid-template-columns: 1fr;
            }
        }
    </style>
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;500;700;900&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="grid-lines"></div>
    <div class="floating-elements">
        <div class="floating-element"></div>
        <div class="floating-element"></div>
        <div class="floating-element"></div>
    </div>
    
    <div class="container">
        <div class="header">
            <h1>IQ<span style="color: var(--accent)">Blaze</span> <br>ADMIN PANEL</h1>
            <p>Manage your quiz system with powerful administrative tools</p>
            <div class="admin-badge">ADMINISTRATOR MODE</div>
            <div class="user-info">
                <div class="user-badge">
                    <%= session.getAttribute("userId") %>
                </div>
                <a href="javascript:logout()" class="logout-btn">Logout</a>
            </div>
        </div>
        
        <div class="dashboard-stats">
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-chart-bar"></i></div>
                <div class="stat-value"><%= totalQuestions %></div>
                <div class="stat-label">Total Questions</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-users"></i></div>
                <div class="stat-value"><%= totalUsers %></div>
                <div class="stat-label">Registered Users</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-bullseye"></i></div>
                <div class="stat-value"><%= quizzesTaken %></div>
                <div class="stat-label">Quizzes Taken</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-star"></i></div>
                <div class="stat-value"><%= averageScore %>%</div>
                <div class="stat-label">Average Score</div>
            </div>
        </div>
        
        <div class="admin-actions">
            <div class="action-card">
                <div class="action-icon"><i class="fas fa-plus-circle"></i></div>
                <div class="action-title">Add Questions</div>
                <div class="action-description">Create new quiz questions with multiple choice options and set the correct answers.</div>
                <a href="AddQuestion.jsp" class="action-btn" onclick="window.location.href='AddQuestion.jsp'; return true;">Go to Question Manager</a>
            </div>
            <div class="action-card">
                <div class="action-icon"><i class="fas fa-edit"></i></div>
                <div class="action-title">Manage Questions</div>
                <div class="action-description">Edit, update, or delete existing questions in the quiz database.</div>
                <a href="ManageQuestion.jsp" class="action-btn">Manage Questions</a>
            </div>
            <div class="action-card">
                <div class="action-icon"><i class="fas fa-chart-line"></i></div>
                <div class="action-title">View Results</div>
                <div class="action-description">Analyze quiz results, user performance, and generate reports.</div>
                <a href="ViewResults.jsp" class="action-btn">View Analytics</a>
            </div>
            <div class="action-card">
                <div class="action-icon"><i class="fas fa-user-cog"></i></div>
                <div class="action-title">User Management</div>
                <div class="action-description">Manage user accounts, permissions, and access controls.</div>
                <a href="User.jsp" class="action-btn">Manage Users</a>
            </div>
        </div>
        
        <div class="recent-activity">
            <h3 class="section-title">Recent Activity</h3>
            <ul class="activity-list">
                <li class="activity-item">
                    <div class="activity-icon"><i class="fas fa-plus"></i></div>
                    <div class="activity-text">New question added: "What is the capital of France?"</div>
                    <div class="activity-time">2 hours ago</div>
                </li>
                <li class="activity-item">
                    <div class="activity-icon"><i class="fas fa-user"></i></div>
                    <div class="activity-text">User "john_doe" completed the quiz with score 85%</div>
                    <div class="activity-time">5 hours ago</div>
                </li>
                <li class="activity-item">
                    <div class="activity-icon"><i class="fas fa-edit"></i></div>
                    <div class="activity-text">Question #23 updated: Correct answer changed</div>
                    <div class="activity-time">Yesterday</div>
                </li>
                <li class="activity-item">
                    <div class="activity-icon"><i class="fas fa-user-plus"></i></div>
                    <div class="activity-text">New user registered: "sarah_smith"</div>
                    <div class="activity-time">2 days ago</div>
                </li>
            </ul>
        </div>
    </div>

    <script>
        
        document.addEventListener('DOMContentLoaded', function() {
           
            const headerText = document.querySelector('.header h1');
            if (headerText) {
                headerText.style.animation = 'pulse 3s infinite';
            }
            
           
            const statCards = document.querySelectorAll('.stat-card');
            statCards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.1}s`;
                card.style.animation = 'fadeInUp 0.5s ease forwards';
            });
            
           
            const actionCards = document.querySelectorAll('.action-card');
            actionCards.forEach(card => {
                card.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-5px) scale(1.02)';
                });
                
                card.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0) scale(1)';
                });
            });
            
            // Ensure action buttons are clickable
            const actionButtons = document.querySelectorAll('.action-btn');
            actionButtons.forEach(button => {
                button.addEventListener('click', function(e) {
                    // Don't prevent default - let the link work normally
                    console.log('Button clicked:', this.href);
                    
                    // Add visual feedback
                    this.style.transform = 'scale(0.95)';
                    setTimeout(() => {
                        this.style.transform = '';
                    }, 150);
                });
            });
        });
        
       
        const style = document.createElement('style');
        style.textContent = `
            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(20px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
        `;
        document.head.appendChild(style);
        
        // Logout function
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