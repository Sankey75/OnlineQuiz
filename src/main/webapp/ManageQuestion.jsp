<%@ page session="true" %>
<%
   String role = (String) session.getAttribute("role");
   if(role == null || !"admin".equals(role)){
       response.sendRedirect("Login.jsp");
       return;
   }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Questions - IQBlaze</title>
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
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            min-height: 80vh;
        }
        
        .header {
            text-align: center;
            margin-bottom: 40px;
            padding: 20px;
            border-bottom: 1px solid rgba(0, 243, 255, 0.3);
            position: relative;
            width: 100%;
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
        
        .coming-soon-container {
            background: var(--card-bg);
            border-radius: 20px;
            padding: 60px 40px;
            border: 1px solid rgba(0, 243, 255, 0.2);
            backdrop-filter: blur(10px);
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.4);
            text-align: center;
            max-width: 700px;
            width: 100%;
            position: relative;
            overflow: hidden;
            margin: 40px 0;
        }
        
        .coming-soon-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
        }
        
        .coming-soon-icon {
            font-size: 5rem;
            margin-bottom: 30px;
            color: var(--primary);
            animation: pulse 2s infinite;
        }
        
        .coming-soon-title {
            font-size: 2.5rem;
            margin-bottom: 20px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            text-shadow: var(--glow);
        }
        
        .coming-soon-description {
            font-size: 1.2rem;
            margin-bottom: 30px;
            opacity: 0.8;
            line-height: 1.6;
        }
        
        .progress-container {
            width: 100%;
            background: rgba(0, 243, 255, 0.1);
            border-radius: 10px;
            height: 12px;
            margin: 30px 0;
            overflow: hidden;
        }
        
        .progress-bar {
            height: 100%;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
            border-radius: 10px;
            width: 65%;
            position: relative;
            animation: progress-animation 3s infinite;
        }
        
        .back-btn {
            display: inline-block;
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: var(--dark);
            border: none;
            padding: 12px 30px;
            font-size: 1.1rem;
            font-weight: bold;
            border-radius: 25px;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            margin-top: 20px;
        }
        
        .back-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0, 243, 255, 0.4);
        }
        
        .feature-list {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
            margin-top: 40px;
        }
        
        .feature-item {
            background: rgba(0, 243, 255, 0.05);
            border: 1px solid rgba(0, 243, 255, 0.2);
            border-radius: 10px;
            padding: 15px;
            width: 180px;
            text-align: center;
            transition: all 0.3s;
        }
        
        .feature-item:hover {
            transform: translateY(-5px);
            border-color: var(--primary);
            box-shadow: 0 5px 15px rgba(0, 243, 255, 0.2);
        }
        
        .feature-icon {
            font-size: 2rem;
            margin-bottom: 10px;
            color: var(--primary);
        }
        
        .feature-text {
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
            75% { transform:translate(100px, -100px) rotate(270deg);}
            100% { transform: translate(0, 0) rotate(360deg); }
        }
        
        @keyframes pulse {
            0% { transform: scale(1); opacity: 1; }
            50% { transform: scale(1.05); opacity: 0.8; }
            100% { transform: scale(1); opacity: 1; }
        }
        
        @keyframes progress-animation {
            0% { width: 65%; }
            50% { width: 70%; }
            100% { width: 65%; }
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
            
            .coming-soon-container {
                padding: 40px 20px;
            }
            
            .coming-soon-title {
                font-size: 2rem;
            }
            
            .feature-list {
                flex-direction: column;
                align-items: center;
            }
            
            .feature-item {
                width: 100%;
                max-width: 250px;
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
            <h1>IQ<span style="color: var(--accent)">Blaze</span> <br>MANAGE QUESTIONS</h1>
            <p>Advanced question management system</p>
            <div class="admin-badge">ADMINISTRATOR MODE</div>
            <div class="user-info">
                <div class="user-badge">
                    <%= session.getAttribute("userId") %>
                </div>
                <a href="javascript:logout()" class="logout-btn">Logout</a>
            </div>
        </div>
        
        <div class="coming-soon-container">
            <div class="coming-soon-icon">
                <i class="fas fa-cogs"></i>
            </div>
            <h2 class="coming-soon-title">COMING SOON</h2>
            <p class="coming-soon-description">
                We're working hard to bring you a powerful question management system that will allow you to edit, update, delete, and organize all your quiz questions with ease.
            </p>
            
            <div class="progress-container">
                <div class="progress-bar"></div>
            </div>
            
            <p style="margin-bottom: 20px; opacity: 0.7;">
                Estimated completion: <strong>2 weeks</strong>
            </p>
            
            <a href="Admin.jsp" class="back-btn">
                <i class="fas fa-arrow-left"></i> Back to Admin Panel
            </a>
        </div>
        
        <div class="feature-list">
            <div class="feature-item">
                <div class="feature-icon">
                    <i class="fas fa-edit"></i>
                </div>
                <div class="feature-text">Bulk Edit Questions</div>
            </div>
            <div class="feature-item">
                <div class="feature-icon">
                    <i class="fas fa-filter"></i>
                </div>
                <div class="feature-text">Advanced Filtering</div>
            </div>
            <div class="feature-item">
                <div class="feature-icon">
                    <i class="fas fa-tags"></i>
                </div>
                <div class="feature-text">Category Management</div>
            </div>
            <div class="feature-item">
                <div class="feature-icon">
                    <i class="fas fa-search"></i>
                </div>
                <div class="feature-text">Smart Search</div>
            </div>
            <div class="feature-item">
                <div class="feature-icon">
                    <i class="fas fa-chart-bar"></i>
                </div>
                <div class="feature-text">Usage Analytics</div>
            </div>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Add animation to the coming soon container
            const comingSoonContainer = document.querySelector('.coming-soon-container');
            if (comingSoonContainer) {
                comingSoonContainer.style.animation = 'fadeInUp 0.8s ease forwards';
            }
            
            // Add staggered animation to feature items
            const featureItems = document.querySelectorAll('.feature-item');
            featureItems.forEach((item, index) => {
                item.style.animationDelay = `${index * 0.1}s`;
                item.style.animation = 'fadeInUp 0.5s ease forwards';
            });
            
            // Add hover effect to back button
            const backBtn = document.querySelector('.back-btn');
            if (backBtn) {
                backBtn.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-3px)';
                });
                
                backBtn.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0)';
                });
            }
        });
        
        // Add CSS animations
        const style = document.createElement('style');
        style.textContent = `
            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(30px);
                }
                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }
            
            .coming-soon-container {
                opacity: 0;
            }
            
            .feature-item {
                opacity: 0;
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