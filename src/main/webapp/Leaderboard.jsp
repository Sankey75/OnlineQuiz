<%@ page session="true" %>
<%
   String username = (String) session.getAttribute("username");
   if(username == null){
       response.sendRedirect("Login.jsp");
       return;
   }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Leaderboard - IQBlaze</title>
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
        
        .header {
            background: rgba(0, 0, 0, 0.7);
            backdrop-filter: blur(10px);
            padding: 15px 0;
            margin-bottom: 30px;
            border-radius: 10px;
        }
        
        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 30px;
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
        
        .nav-links {
            display: flex;
            gap: 20px;
        }
        
        .nav-links a {
            color: var(--light);
            text-decoration: none;
            padding: 8px 16px;
            border-radius: 5px;
            transition: var(--transition);
        }
        
        .nav-links a:hover {
            background: var(--primary);
        }
        
        .leaderboard-title {
            text-align: center;
            font-size: 2.5rem;
            margin-bottom: 30px;
            background: linear-gradient(to right, var(--primary), var(--accent));
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .leaderboard-table {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        th {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: white;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        tr:hover {
            background: rgba(255, 255, 255, 0.05);
        }
        
        .rank {
            font-weight: bold;
            font-size: 1.2rem;
        }
        
        .rank-1 { color: #ffd700; }
        .rank-2 { color: #c0c0c0; }
        .rank-3 { color: #cd7f32; }
        
        .score {
            font-weight: bold;
            color: var(--success);
        }
        
        .current-user {
            background: rgba(0, 201, 255, 0.2);
            border: 2px solid var(--accent);
        }
        
        .no-data {
            text-align: center;
            padding: 50px;
            color: var(--gray);
            font-size: 1.2rem;
        }
        
        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            background: var(--primary);
            color: white;
            text-decoration: none;
            padding: 12px 24px;
            border-radius: 8px;
            transition: var(--transition);
            margin-bottom: 20px;
        }
        
        .back-btn:hover {
            background: var(--secondary);
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <div class="header-content">
                <div class="logo">
                    <i class="fas fa-bolt"></i>
                    <span class="logo-text">IQBlaze</span>
                </div>
                <div class="nav-links">
                    <a href="User.jsp"><i class="fas fa-dashboard"></i> Dashboard</a>
                    <a href="Quiz"><i class="fas fa-play"></i> Take Quiz</a>
                    <a href="javascript:logout()"><i class="fas fa-sign-out-alt"></i> Logout</a>
                </div>
            </div>
        </div>
        
        <a href="User.jsp" class="back-btn">
            <i class="fas fa-arrow-left"></i> Back to Dashboard
        </a>
        
        <h1 class="leaderboard-title">
            <i class="fas fa-trophy"></i> Leaderboard
        </h1>
        
        <div class="leaderboard-table">
            <table>
                <thead>
                    <tr>
                        <th><i class="fas fa-medal"></i> Rank</th>
                        <th><i class="fas fa-user"></i> Username</th>
                        <th><i class="fas fa-star"></i> Best Score</th>
                        <th><i class="fas fa-chart-line"></i> Average Score</th>
                        <th><i class="fas fa-play-circle"></i> Quizzes Taken</th>
                        <th><i class="fas fa-calendar"></i> Member Since</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- Sample leaderboard data - In production, this would come from database -->
                    <tr class="<%= username.equals("testuser") ? "current-user" : "" %>">
                        <td class="rank rank-1">1</td>
                        <td>QuizMaster2024</td>
                        <td class="score">95%</td>
                        <td>87%</td>
                        <td>25</td>
                        <td>Jan 2024</td>
                    </tr>
                    <tr class="<%= username.equals("john_doe") ? "current-user" : "" %>">
                        <td class="rank rank-2">2</td>
                        <td>BrainiacJohn</td>
                        <td class="score">92%</td>
                        <td>84%</td>
                        <td>18</td>
                        <td>Feb 2024</td>
                    </tr>
                    <tr class="<%= username.equals("jane_smith") ? "current-user" : "" %>">
                        <td class="rank rank-3">3</td>
                        <td>SmartJane</td>
                        <td class="score">89%</td>
                        <td>81%</td>
                        <td>22</td>
                        <td>Jan 2024</td>
                    </tr>
                    <tr class="<%= username.equals("testuser") ? "current-user" : "" %>">
                        <td class="rank">4</td>
                        <td><%= username %></td>
                        <td class="score">85%</td>
                        <td>78%</td>
                        <td>12</td>
                        <td>Mar 2024</td>
                    </tr>
                    <tr>
                        <td class="rank">5</td>
                        <td>KnowledgeSeeker</td>
                        <td class="score">82%</td>
                        <td>75%</td>
                        <td>15</td>
                        <td>Feb 2024</td>
                    </tr>
                </tbody>
            </table>
            
            <div style="margin-top: 20px; text-align: center; color: var(--gray);">
                <p><i class="fas fa-info-circle"></i> Your current position is highlighted in blue</p>
                <p>Keep taking quizzes to improve your ranking!</p>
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
