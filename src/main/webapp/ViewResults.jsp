<%@ page session="true" %>
<%
   // Check if user is admin
   String role = (String) session.getAttribute("role");
   if(role == null || !"admin".equals(role)){
       response.sendRedirect("Login.jsp");
       return;
   }
   
   // Sample analytics data (in production, this would come from database)
   int totalQuizzes = 342;
   int totalUsers = 128;
   int totalQuestions = 45;
   double averageScore = 72.5;
   int todayQuizzes = 23;
   int weeklyQuizzes = 156;
   int monthlyQuizzes = 289;
   
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Results & Analytics - IQBlaze Admin</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        :root {
            --primary: #ff6b35;
            --secondary: #ff8e53;
            --accent: #00c9ff;
            --light: #f8f9fa;
            --dark: #1a1a2e;
            --darker: #0d0d1a;
            --success: #4cc9f0;
            --warning: #f8961e;
            --danger: #e63946;
            --gray: #6c757d;
            --card-bg: rgba(255, 255, 255, 0.1);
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
            width: 95%;
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .header {
            background: rgba(0, 0, 0, 0.7);
            backdrop-filter: blur(10px);
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 30px;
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
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .nav-links a:hover {
            background: var(--primary);
        }
        
        .page-title {
            text-align: center;
            font-size: 2.5rem;
            margin-bottom: 30px;
            background: linear-gradient(to right, var(--primary), var(--accent));
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .stats-overview {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 40px;
        }
        
        .stat-card {
            background: var(--card-bg);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 25px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            transition: var(--transition);
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
            border-color: var(--accent);
        }
        
        .stat-icon {
            font-size: 2.5rem;
            margin-bottom: 15px;
            color: var(--accent);
        }
        
        .stat-value {
            font-size: 2rem;
            font-weight: bold;
            margin-bottom: 5px;
            color: var(--primary);
        }
        
        .stat-label {
            font-size: 1rem;
            opacity: 0.8;
        }
        
        .analytics-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 30px;
            margin-bottom: 40px;
        }
        
        .chart-container {
            background: var(--card-bg);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 30px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
        }
        
        .chart-title {
            font-size: 1.5rem;
            margin-bottom: 20px;
            color: var(--primary);
            text-align: center;
        }
        
        .performance-summary {
            background: var(--card-bg);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 30px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
        }
        
        .summary-title {
            font-size: 1.5rem;
            margin-bottom: 20px;
            color: var(--primary);
            text-align: center;
        }
        
        .performance-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 0;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .performance-item:last-child {
            border-bottom: none;
        }
        
        .performance-metric {
            font-weight: 600;
        }
        
        .performance-value {
            color: var(--success);
            font-weight: bold;
        }
        
        
        .export-section {
            text-align: center;
            margin-top: 40px;
        }
        
        .export-btn {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: white;
            border: none;
            padding: 15px 30px;
            border-radius: 50px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
            margin: 0 10px;
        }
        
        .export-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(255, 107, 53, 0.4);
        }
        
        .filter-section {
            background: var(--card-bg);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 30px;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .filter-title {
            font-size: 1.2rem;
            margin-bottom: 15px;
            color: var(--primary);
        }
        
        .filter-controls {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
            align-items: center;
        }
        
        .filter-group {
            display: flex;
            flex-direction: column;
            gap: 5px;
        }
        
        .filter-group label {
            font-size: 0.9rem;
            color: var(--gray);
        }
        
        .filter-group select,
        .filter-group input {
            padding: 8px 12px;
            border-radius: 5px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            background: rgba(255, 255, 255, 0.1);
            color: var(--light);
        }
        
        @media (max-width: 768px) {
            .analytics-grid {
                grid-template-columns: 1fr;
            }
            
            .header {
                flex-direction: column;
                gap: 15px;
            }
            
            .nav-links {
                flex-wrap: wrap;
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <div class="logo">
                <i class="fas fa-bolt"></i>
                <span class="logo-text">IQBlaze</span>
            </div>
            <div class="nav-links">
                <a href="Admin.jsp"><i class="fas fa-dashboard"></i> Dashboard</a>
                <a href="AddQuestion.jsp"><i class="fas fa-plus"></i> Add Questions</a>
                <a href="ManageQuestions.jsp"><i class="fas fa-edit"></i> Manage</a>
                <a href="javascript:logout()"><i class="fas fa-sign-out-alt"></i> Logout</a>
            </div>
        </div>
        
        <h1 class="page-title">
            <i class="fas fa-chart-line"></i> Quiz Results & Analytics
        </h1>
        
        <div class="filter-section">
            <div class="filter-title">
                <i class="fas fa-filter"></i> Filter Results
            </div>
            <div class="filter-controls">
                <div class="filter-group">
                    <label>Time Period</label>
                    <select>
                        <option>Last 7 days</option>
                        <option>Last 30 days</option>
                        <option>Last 3 months</option>
                        <option>All time</option>
                    </select>
                </div>
                <div class="filter-group">
                    <label>Quiz Category</label>
                    <select>
                        <option>All Categories</option>
                        <option>General Knowledge</option>
                        <option>Science</option>
                        <option>History</option>
                        <option>Math</option>
                    </select>
                </div>
                <div class="filter-group">
                    <label>Score Range</label>
                    <select>
                        <option>All Scores</option>
                        <option>90-100%</option>
                        <option>80-89%</option>
                        <option>70-79%</option>
                        <option>Below 70%</option>
                    </select>
                </div>
            </div>
        </div>
        
        <div class="stats-overview">
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-chart-bar"></i></div>
                <div class="stat-value"><%= totalQuizzes %></div>
                <div class="stat-label">Total Quiz Attempts</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-calendar-day"></i></div>
                <div class="stat-value"><%= todayQuizzes %></div>
                <div class="stat-label">Today's Quizzes</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-calendar-week"></i></div>
                <div class="stat-value"><%= weeklyQuizzes %></div>
                <div class="stat-label">This Week</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-star"></i></div>
                <div class="stat-value"><%= String.format("%.1f", averageScore) %>%</div>
                <div class="stat-label">Average Score</div>
            </div>
        </div>
        
        <div class="analytics-grid">
            <div class="chart-container">
                <div class="chart-title">Quiz Performance Trends</div>
                <canvas id="performanceChart" width="400" height="200"></canvas>
            </div>
            
            <div class="performance-summary">
                <div class="summary-title">Performance Summary</div>
                <div class="performance-item">
                    <span class="performance-metric">Highest Score</span>
                    <span class="performance-value">95%</span>
                </div>
                <div class="performance-item">
                    <span class="performance-metric">Lowest Score</span>
                    <span class="performance-value">45%</span>
                </div>
                <div class="performance-item">
                    <span class="performance-metric">Most Active User</span>
                    <span class="performance-value">QuizMaster2024</span>
                </div>
                <div class="performance-item">
                    <span class="performance-metric">Completion Rate</span>
                    <span class="performance-value">87%</span>
                </div>
                <div class="performance-item">
                    <span class="performance-metric">Average Time</span>
                    <span class="performance-value">8.5 min</span>
                </div>
            </div>
        </div>
        
        
        <div class="export-section">
            <a href="#" class="export-btn" onclick="exportToPDF()">
                <i class="fas fa-file-pdf"></i> Export to PDF
            </a>
            <a href="#" class="export-btn" onclick="exportToExcel()">
                <i class="fas fa-file-excel"></i> Export to Excel
            </a>
            <a href="#" class="export-btn" onclick="printReport()">
                <i class="fas fa-print"></i> Print Report
            </a>
        </div>
    </div>
    
    <script>
        // Performance Chart
        const ctx = document.getElementById('performanceChart').getContext('2d');
        const performanceChart = new Chart(ctx, {
            type: 'line',
            data: {
                labels: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
                datasets: [{
                    label: 'Average Score',
                    data: [72, 75, 78, 74, 80, 85, 82],
                    borderColor: '#ff6b35',
                    backgroundColor: 'rgba(255, 107, 53, 0.1)',
                    borderWidth: 3,
                    fill: true,
                    tension: 0.4
                }, {
                    label: 'Quiz Attempts',
                    data: [45, 52, 48, 61, 55, 67, 58],
                    borderColor: '#00c9ff',
                    backgroundColor: 'rgba(0, 201, 255, 0.1)',
                    borderWidth: 3,
                    fill: true,
                    tension: 0.4
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: {
                        labels: {
                            color: '#f8f9fa'
                        }
                    }
                },
                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: {
                            color: '#f8f9fa'
                        },
                        grid: {
                            color: 'rgba(255, 255, 255, 0.1)'
                        }
                    },
                    x: {
                        ticks: {
                            color: '#f8f9fa'
                        },
                        grid: {
                            color: 'rgba(255, 255, 255, 0.1)'
                        }
                    }
                }
            }
        });
        
        // Export functions
        function exportToPDF() {
            alert('PDF export functionality would be implemented here');
        }
        
        function exportToExcel() {
            alert('Excel export functionality would be implemented here');
        }
        
        function printReport() {
            window.print();
        }
        
        // Auto-refresh data every 30 seconds
        setInterval(function() {
            // In production, this would fetch fresh data from the server
            console.log('Refreshing analytics data...');
        }, 30000);
        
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
