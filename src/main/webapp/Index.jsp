<%@ page session="false" %>
<html>
<head>
    <title>IQBlaze | Online Quiz System</title>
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
            text-align: center;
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
            -webkit-text-fill-color: transparent;
            font-weight: 800;
        }
        
        nav ul {
            display: flex;
            list-style: none;
            gap: 25px;
        }
        
        nav a {
            color: var(--light);
            text-decoration: none;
            font-weight: 500;
            transition: var(--transition);
            padding: 8px 12px;
            border-radius: 5px;
        }
        
        nav a:hover, nav a.active {
            background: var(--primary);
            color: white;
        }
        
        .auth-buttons {
            display: flex;
            gap: 15px;
        }
        
        .btn {
            padding: 10px 20px;
            border-radius: 50px;
            border: none;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            gap: 8px;
            text-decoration: none;
        }
        
        .btn-primary {
            background: var(--primary);
            color: white;
        }
        
        .btn-primary:hover {
            background: var(--secondary);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 107, 53, 0.4);
        }
        
        .btn-outline {
            background: transparent;
            color: var(--light);
            border: 2px solid var(--light);
        }
        
        .btn-outline:hover {
            background: var(--light);
            color: var(--dark);
        }
        
        /* Hero Section */
        .hero {
            padding: 80px 0;
            text-align: center;
        }
        
        .hero h1 {
            font-size: 3.5rem;
            margin-bottom: 20px;
            background: linear-gradient(to right, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .hero p {
            font-size: 1.2rem;
            max-width: 700px;
            margin: 0 auto 30px;
            color: #b8b8b8;
        }
        
        .hero-buttons {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 30px;
        }
        
        .btn-large {
            padding: 15px 30px;
            font-size: 1.1rem;
        }
        
        .btn-accent {
            background: var(--accent);
            color: white;
        }
        
        .btn-accent:hover {
            background: #00a5d6;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 201, 255, 0.4);
        }
        
        /* Features Section */
        .section-title {
            text-align: center;
            margin: 60px 0 40px;
            font-size: 2.5rem;
        }
        
        .features {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
            margin-bottom: 60px;
        }
        
        .feature-card {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 15px;
            padding: 30px;
            text-align: center;
            transition: var(--transition);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
        }
        
        .feature-icon {
            font-size: 3rem;
            margin-bottom: 20px;
            color: var(--success);
        }
        
        .feature-card h3 {
            font-size: 1.5rem;
            margin-bottom: 15px;
        }
        
        /* Quiz Categories */
        .categories {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
            margin-bottom: 60px;
        }
        
        .category-card {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 15px;
            padding: 25px;
            text-align: center;
            transition: var(--transition);
            position: relative;
            overflow: hidden;
            cursor: pointer;
        }
        
        .category-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: var(--primary);
        }
        
        .category-card:nth-child(2)::before {
            background: var(--accent);
        }
        
        .category-card:nth-child(3)::before {
            background: var(--success);
        }
        
        .category-card:nth-child(4)::before {
            background: var(--warning);
        }
        
        .category-card:hover {
            transform: translateY(-5px);
            background: rgba(255, 255, 255, 0.1);
        }
        
        .category-icon {
            font-size: 2.5rem;
            margin-bottom: 15px;
            color: var(--primary);
        }
        
        /* Stats Section */
        .stats {
            display: flex;
            justify-content: space-around;
            flex-wrap: wrap;
            margin: 60px 0;
            background: rgba(255, 255, 255, 0.05);
            border-radius: 15px;
            padding: 40px 20px;
        }
        
        .stat-item {
            text-align: center;
            padding: 20px;
        }
        
        .stat-number {
            font-size: 3rem;
            font-weight: 700;
            background: linear-gradient(to right, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            display: block;
        }
        
        .stat-label {
            font-size: 1.2rem;
            color: #b8b8b8;
        }
        
        /* Footer */
        footer {
            background: rgba(0, 0, 0, 0.8);
            padding: 40px 0;
            margin-top: 60px;
        }
        
        .footer-content {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 30px;
        }
        
        .footer-section {
            flex: 1;
            min-width: 250px;
        }
        
        .footer-section h3 {
            margin-bottom: 20px;
            color: var(--success);
        }
        
        .footer-section ul {
            list-style: none;
        }
        
        .footer-section ul li {
            margin-bottom: 10px;
        }
        
        .footer-section a {
            color: #b8b8b8;
            text-decoration: none;
            transition: var(--transition);
        }
        
        .footer-section a:hover {
            color: var(--light);
        }
        
        .social-icons {
            display: flex;
            gap: 15px;
            margin-top: 20px;
        }
        
        .social-icons a {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 40px;
            height: 40px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            transition: var(--transition);
        }
        
        .social-icons a:hover {
            background: var(--primary);
            transform: translateY(-3px);
        }
        
        .copyright {
            text-align: center;
            margin-top: 40px;
            padding-top: 20px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            color: #b8b8b8;
        }
        
        /* Marquee Replacement */
        .scrolling-text {
            background: linear-gradient(90deg, var(--primary), var(--accent));
            padding: 15px 0;
            margin: 30px 0;
            overflow: hidden;
            position: relative;
        }
        
        .scrolling-content {
            display: flex;
            animation: scroll 20s linear infinite;
            white-space: nowrap;
        }
        
        .scrolling-content span {
            padding: 0 30px;
            font-size: 1.2rem;
            font-weight: 600;
        }
        
        @keyframes scroll {
            0% { transform: translateX(100%); }
            100% { transform: translateX(-100%); }
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                gap: 20px;
            }
            
            nav ul {
                flex-wrap: wrap;
                justify-content: center;
            }
            
            .hero h1 {
                font-size: 2.5rem;
            }
            
            .hero-buttons {
                flex-direction: column;
                align-items: center;
            }
            
            .stats {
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
            <nav>
                <ul>
                    <li><a href="Index.jsp" class="active">Home</a></li>
                    <li><a href="Quiz.jsp">Quizzes</a></li>                    
                    <li><a href="Result.jsp">Result</a></li>
                    <li><a href="AboutUs.jsp">About Us</a></li>
                </ul>
            </nav>
            <div class="auth-buttons">
                <a href="Login.jsp" class="btn btn-outline">
                    <i class="fas fa-sign-in-alt"></i> Login
                </a>
                <a href="Register.jsp" class="btn btn-primary">
                    <i class="fas fa-user-plus"></i> Register
                </a>
            </div>
        </div>
    </header>

    <div class="container">
        <div class="hero">
            <h1>Ignite Your Intellect with IQBlaze</h1>
            <p>Test your knowledge, challenge your limits, and watch your IQ blaze with our interactive quiz platform. Choose from hundreds of quizzes across various categories!</p>
            
            <div class="scrolling-text">
                <div class="scrolling-content">
                    <span><i class="fas fa-rocket"></i> New Quizzes Added Daily!</span>
                    <span><i class="fas fa-trophy"></i> Compete for Top Scores</span>
                    <span><i class="fas fa-chart-bar"></i> Track Your Progress</span>
                    <span><i class="fas fa-bullseye"></i> Personalized Recommendations</span>
                </div>
            </div>
            <div class="hero-buttons">
                <a href="Quiz.jsp" class="btn btn-accent btn-large">
                    <i class="fas fa-play"></i> Start Quiz Now
                </a>
                <a href="Leaderboard.jsp" class="btn btn-outline btn-large">
                    <i class="fas fa-trophy"></i> View Leaderboard
                </a>
            </div>
        <div class="stats">
            <div class="stat-item">
                <span class="stat-number">500+</span>
                <span class="stat-label">Quizzes</span>
            </div>
            <div class="stat-item">
                <span class="stat-number">10K+</span>
                <span class="stat-label">Active Users</span>
            </div>
            <div class="stat-item">
                <span class="stat-number">50+</span>
                <span class="stat-label">Categories</span>
            </div>
            <div class="stat-item">
                <span class="stat-number">95%</span>
                <span class="stat-label">Satisfaction Rate</span>
            </div>
        </div>

        <h2 class="section-title">Why Choose IQBlaze?</h2>
        <div class="features">
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="fas fa-bolt"></i>
                </div>
                <h3>Lightning Fast</h3>
                <p>Experience blazing fast quiz loading and instant result calculation.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="fas fa-brain"></i>
                </div>
                <h3>IQ Focused</h3>
                <p>Quizzes designed to challenge and expand your intellectual capabilities.</p>
            </div>
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="fas fa-chart-line"></i>
                </div>
                <h3>Progress Tracking</h3>
                <p>Monitor your IQ growth and knowledge expansion with detailed analytics.</p>
            </div>
        </div>

        <h2 class="section-title">Popular Quiz Categories</h2>
        <div class="categories">
            <div class="category-card" onclick="selectCategory('Science & Logic')">
                <div class="category-icon">
                    <i class="fas fa-flask"></i>
                </div>
                <h3>Science & Logic</h3>
                <p>Physics, Chemistry, Biology & Logical Reasoning</p>
            </div>
            <div class="category-card" onclick="selectCategory('Technology')">
                <div class="category-icon">
                    <i class="fas fa-laptop-code"></i>
                </div>
                <h3>Technology</h3>
                <p>Programming, AI, Cybersecurity & More</p>
            </div>
            <div class="category-card" onclick="selectCategory('Puzzles & Riddles')">
                <div class="category-icon">
                    <i class="fas fa-puzzle-piece"></i>
                </div>
                <h3>Puzzles & Riddles</h3>
                <p>Challenge your problem-solving skills</p>
            </div>
            <div class="category-card" onclick="selectCategory('General Knowledge')">
                <div class="category-icon">
                    <i class="fas fa-globe"></i>
                </div>
                <h3>General Knowledge</h3>
                <p>History, Geography, Current Affairs & More</p>
            </div>
        </div>
    </div>

    <footer>
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <h3>IQBlaze</h3>
                    <p>Ignite your intellect with our premium quiz platform designed to challenge and expand your knowledge.</p>
                    <div class="social-icons">
                        <a href="https://facebook.com/iqblaze" target="_blank"><i class="fab fa-facebook-f"></i></a>
                        <a href="https://twitter.com/iqblaze" target="_blank"><i class="fab fa-twitter"></i></a>
                        <a href="https://instagram.com/iqblaze" target="_blank"><i class="fab fa-instagram"></i></a>
                        <a href="https://linkedin.com/company/iqblaze" target="_blank"><i class="fab fa-linkedin-in"></i></a>
                    </div>
                </div>
                <div class="footer-section">
                    <h3>Quick Links</h3>
                    <ul>
                        <li><a href="Index.jsp">Home</a></li>
                        <li><a href="Quiz.jsp">All Quizzes</a></li>
                        <li><a href="javascript:showCategories()">Categories</a></li>
                        <li><a href="Leaderboard.jsp">Leaderboard</a></li>
                    </ul>
                </div>
                <div class="footer-section">
                    <h3>Account</h3>
                    <ul>
                        <li><a href="Login.jsp">Login</a></li>
                        <li><a href="Register.jsp">Register</a></li>
                        <li><a href="ProfileSettings.jsp">My Profile</a></li>
                        <li><a href="Result.jsp">Quiz History</a></li>
                    </ul>
                </div>
            </div>
            <div class="copyright">
                <p>&copy; 2025 IQBlaze. All rights reserved. | Created by SANKET SHENDAGE</p>
            </div>
        </div>
    </footer>
    
    <script>
        // Category selection function
        function selectCategory(categoryName) {
            alert('Selected Category: ' + categoryName + '\n\nThis will redirect to Quiz.jsp with the selected category.\n\nIn a full implementation, this would filter quizzes by category.');
            // In a real implementation, you would redirect to Quiz.jsp with category parameter
            window.location.href = 'Quiz.jsp?category=' + encodeURIComponent(categoryName);
        }
        
        // Show categories function
        function showCategories() {
            alert('Quiz Categories:\n\n• Science & Logic\n• Technology\n• Puzzles & Riddles\n• General Knowledge\n\nClick on any category card below to start quizzes in that category!');
            // Scroll to categories section
            document.querySelector('.categories').scrollIntoView({ 
                behavior: 'smooth' 
            });
        }
        
        // Add click effects to feature cards
        document.querySelectorAll('.feature-card').forEach(card => {
            card.addEventListener('click', function() {
                const title = this.querySelector('h3').textContent;
                alert('Feature: ' + title + '\n\nThis feature is part of the IQBlaze platform. Start taking quizzes to experience it!');
            });
        });
        
        // Add hover effects to category cards
        document.querySelectorAll('.category-card').forEach(card => {
            card.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-10px) scale(1.02)';
                this.style.boxShadow = '0 15px 30px rgba(0, 0, 0, 0.3)';
            });
            
            card.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(-5px) scale(1)';
                this.style.boxShadow = 'none';
            });
        });
        
        // Smooth scrolling for navigation links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth'
                    });
                }
            });
        });
        
        // Add loading animation for buttons
        document.querySelectorAll('.btn').forEach(btn => {
            btn.addEventListener('click', function(e) {
                // Don't add loading for external links
                if (this.getAttribute('target') === '_blank') return;
                
                // Add loading state
                const originalText = this.innerHTML;
                this.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Loading...';
                this.style.pointerEvents = 'none';
                
                // Reset after a short delay (for visual feedback)
                setTimeout(() => {
                    this.innerHTML = originalText;
                    this.style.pointerEvents = 'auto';
                }, 1000);
            });
        });
        
        // Stats counter animation
        function animateStats() {
            const statNumbers = document.querySelectorAll('.stat-number');
            
            statNumbers.forEach(stat => {
                const text = stat.textContent;
                let target = 0;
                let suffix = '';
                
                if (text.includes('K+')) {
                    target = parseInt(text) * 1000;
                    suffix = 'K+';
                } else if (text.includes('%')) {
                    target = parseInt(text);
                    suffix = '%';
                } else if (text.includes('+')) {
                    target = parseInt(text);
                    suffix = '+';
                }
                
                if (target > 0) {
                    let current = 0;
                    const increment = target / 50;
                    const timer = setInterval(() => {
                        current += increment;
                        if (current >= target) {
                            current = target;
                            clearInterval(timer);
                        }
                        
                        if (suffix === 'K+') {
                            stat.textContent = Math.round(current/1000) + 'K+';
                        } else {
                            stat.textContent = Math.round(current) + suffix;
                        }
                    }, 30);
                }
            });
        }
        
        // Trigger stats animation when stats section is visible
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    animateStats();
                    observer.unobserve(entry.target);
                }
            });
        });
        
        const statsSection = document.querySelector('.stats');
        if (statsSection) {
            observer.observe(statsSection);
        }
        
        // Welcome message for first-time visitors
        document.addEventListener('DOMContentLoaded', function() {
            // Check if this is a first visit
            if (!localStorage.getItem('iqblaze_visited')) {
                setTimeout(() => {
                    alert('🚀 Welcome to IQBlaze! 🚀\n\nIgnite your intellect with our interactive quiz platform!\n\n✨ Features:\n• 500+ Quizzes across multiple categories\n• Real-time progress tracking\n• Competitive leaderboards\n• Personalized recommendations\n\nClick "Start Quiz Now" to begin your journey!');
                    localStorage.setItem('iqblaze_visited', 'true');
                }, 2000);
            }
        });
    </script>
</body>
</html>