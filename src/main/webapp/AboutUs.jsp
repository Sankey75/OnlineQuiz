<%@ page session="false" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>About Us - IQBlaze | Online Quiz System</title>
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
            padding: 100px 0 80px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }
        
        .hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: url('https://images.unsplash.com/photo-1434030216411-0b793f4b4173?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80') no-repeat center center/cover;
            opacity: 0.1;
            z-index: -1;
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
        
        /* Section Styles */
        .section {
            padding: 80px 0;
        }
        
        .section-title {
            text-align: center;
            margin-bottom: 50px;
            font-size: 2.5rem;
        }
        
        .section-title span {
            background: linear-gradient(to right, var(--primary), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        /* About Content */
        .about-content {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 60px;
            gap: 40px;
        }
        
        .about-text {
            flex: 1;
            min-width: 300px;
        }
        
        .about-text h3 {
            font-size: 2rem;
            margin-bottom: 20px;
            color: var(--light);
        }
        
        .about-text p {
            margin-bottom: 20px;
            color: #b8b8b8;
            font-size: 1.1rem;
        }
        
        .about-image {
            flex: 1;
            min-width: 300px;
            text-align: center;
        }
        
        .about-image img {
            width: 100%;
            height: 380px;
            object-fit: cover;
            object-position: center;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            display: block;
        }
        
        /* Features Section */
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
        
        /* Team Section */
        .team-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
        }
        
        .team-member {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 15px;
            overflow: hidden;
            text-align: center;
            transition: var(--transition);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .team-member:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
        }
        
        .member-image {
            height: 250px;
            overflow: hidden;
        }
        
        .member-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            object-position: center;
            transition: transform 0.5s ease;
        }
        
        .team-member:hover .member-image img {
            transform: scale(1.1);
        }
        
        .member-info {
            padding: 20px;
        }
        
        .member-info h3 {
            font-size: 1.3rem;
            margin-bottom: 5px;
        }
        
        .member-info p {
            color: var(--accent);
            font-weight: 500;
            margin-bottom: 10px;
        }
        
        .member-info .social-links {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-top: 15px;
        }
        
        .social-links a {
            color: #b8b8b8;
            font-size: 1.2rem;
            transition: var(--transition);
        }
        
        .social-links a:hover {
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
            
            .about-content {
                flex-direction: column;
            }
            
            .about-image img {
                height: 240px;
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
                    <li><a href="Index.jsp">Home</a></li>
                    <li><a href="Quiz.jsp">Quizzes</a></li>
                    <li><a href="Result.jsp">Result</a></li>
                    <li><a href="AboutUs.jsp" class="active">About Us</a></li>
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
            <h1>About IQBlaze</h1>
            <p>Igniting minds through innovative quiz experiences since 2025</p>
        </div>

        <section class="section">
            <h2 class="section-title">Our <span>Story</span></h2>
            <div class="about-content">
                <div class="about-text">
                    <h3>Revolutionizing Online Learning Since 2025</h3>
                    <p>IQBlaze was founded in 2025 with a simple yet powerful vision: to make learning engaging, accessible, and effective for everyone. Our platform combines cutting-edge technology with pedagogical expertise to create an unparalleled quiz experience.</p>
                    <p>What started as a small project among educators has grown into a comprehensive platform serving thousands of users worldwide. We believe that assessment should be more than just a test—it should be an opportunity for growth, discovery, and motivation.</p>
                    <p>Our team of educators, developers, and designers work tirelessly to ensure that every quiz on our platform is not only educational but also enjoyable. We're committed to continuous improvement and innovation in the ed-tech space.</p>
                </div>
                <div class="about-image">
                    <img src="https://images.unsplash.com/photo-1522202176988-66273c2fd55f?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80" alt="Our Team">
                </div>
            </div>
        </section>

        <section class="section">
            <h2 class="section-title">Why <span>Choose IQBlaze?</span></h2>
            <div class="features">
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-rocket"></i>
                    </div>
                    <h3>Lightning Fast</h3>
                    <p>Our platform is optimized for speed, ensuring smooth quiz experiences even with complex questions and multimedia content.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-shield-alt"></i>
                    </div>
                    <h3>Secure & Reliable</h3>
                    <p>We employ industry-leading security measures to protect your data and ensure the integrity of every assessment.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-mobile-alt"></i>
                    </div>
                    <h3>Mobile Friendly</h3>
                    <p>Access quizzes from any device with our responsive design that works seamlessly on desktops, tablets, and phones.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-chart-line"></i>
                    </div>
                    <h3>Advanced Analytics</h3>
                    <p>Gain insights into performance with detailed analytics and progress tracking for both learners and educators.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-puzzle-piece"></i>
                    </div>
                    <h3>Diverse Question Types</h3>
                    <p>From multiple choice to interactive media questions, our platform supports a wide variety of question formats.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">
                        <i class="fas fa-users"></i>
                    </div>
                    <h3>Collaborative Features</h3>
                    <p>Create study groups, share quizzes, and compete with friends to make learning a social experience.</p>
                </div>
            </div>
        </section>

        <section class="section">
            <h2 class="section-title">Meet Our <span>Team</span></h2>
            <div class="team-grid">
                <div class="team-member">
                    <div class="member-image">
                        <img src="https://media.tenor.com/8CujUKCUeUkAAAAe/alan-becker-king-orange.png" alt="Team Member">
                    </div>
                    <div class="member-info">
                        <h3>Sanket Shendage</h3>
                        <p>Founder & CEO</p>
                        <div class="social-links">
                            <a href="https://linkedin.com/in/sanket-shendage" target="_blank"><i class="fab fa-linkedin"></i></a>
                            <a href="https://twitter.com/sanket_shendage" target="_blank"><i class="fab fa-twitter"></i></a>
                            <a href="https://github.com/sanket-shendage" target="_blank"><i class="fab fa-github"></i></a>
                        </div>
                    </div>
                </div>
                <div class="team-member">
                    <div class="member-image">
                        <img src="https://static.wikia.nocookie.net/d1627bfd-cafa-4244-9ce9-9713a69c680b/scale-to-width/755" alt="Team Member">
                    </div>
                    <div class="member-info">
                        <h3>Anushka Ingle</h3>
                        <p>Head of Education</p>
                        <div class="social-links">
                            <a href="https://linkedin.com/in/anushka-ingle" target="_blank"><i class="fab fa-linkedin"></i></a>
                            <a href="https://twitter.com/anushka_ingle" target="_blank"><i class="fab fa-twitter"></i></a>
                            <a href="https://github.com/anushka-ingle" target="_blank"><i class="fab fa-github"></i></a>
                        </div>
                    </div>
                </div>
                <div class="team-member">
                    <div class="member-image">
                        <img src="https://i.pinimg.com/474x/f5/82/36/f582360e85819b3ab31df3f5d94bfa97.jpg" alt="Team Member">
                    </div>
                    <div class="member-info">
                        <h3>Shehjad Sayyad</h3>
                        <p>Lead Developer</p>
                        <div class="social-links">
                            <a href="https://linkedin.com/in/shehjad-sayyad" target="_blank"><i class="fab fa-linkedin"></i></a>
                            <a href="https://twitter.com/shehjad_sayyad" target="_blank"><i class="fab fa-twitter"></i></a>
                            <a href="https://github.com/shehjad-sayyad" target="_blank"><i class="fab fa-github"></i></a>
                        </div>
                    </div>
                </div>
                <div class="team-member">
                    <div class="member-image">
                        <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTDHaHv43M1LFdBlcBlZ0g2FHD4qzYBs6JLBw&s" alt="Team Member">
                    </div>
                    <div class="member-info">
                        <h3>Vedant Kale</h3>
                        <p>UX/UI Designer</p>
                        <div class="social-links">
                            <a href="https://linkedin.com/in/vedant-kale" target="_blank"><i class="fab fa-linkedin"></i></a>
                            <a href="https://twitter.com/vedant_kale" target="_blank"><i class="fab fa-twitter"></i></a>
                            <a href="https://github.com/vedant-kale" target="_blank"><i class="fab fa-github"></i></a>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <div class="stats">
            <div class="stat-item">
                <span class="stat-number">50K+</span>
                <span class="stat-label">Active Users</span>
            </div>
            <div class="stat-item">
                <span class="stat-number">10K+</span>
                <span class="stat-label">Quizzes Created</span>
            </div>
            <div class="stat-item">
                <span class="stat-number">95%</span>
                <span class="stat-label">User Satisfaction</span>
            </div>
            <div class="stat-item">
                <span class="stat-number">50+</span>
                <span class="stat-label">Categories</span>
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
    </footer>

    <script>
        // Simple animation for stats counter
        document.addEventListener('DOMContentLoaded', function() {
            const statItems = document.querySelectorAll('.stat-item .stat-number');
            
            statItems.forEach(item => {
                const originalText = item.textContent;
                let target;
                
                if (originalText.includes('K+')) {
                    target = parseInt(originalText) * 1000;
                } else if (originalText.includes('%')) {
                    target = parseInt(originalText);
                } else {
                    target = parseInt(originalText);
                }
                
                let current = 0;
                const increment = target / 50;
                const timer = setInterval(() => {
                    current += increment;
                    if (current >= target) {
                        current = target;
                        clearInterval(timer);
                    }
                    
                    if (originalText.includes('K+')) {
                        item.textContent = Math.round(current/1000) + 'K+';
                    } else if (originalText.includes('%')) {
                        item.textContent = Math.round(current) + '%';
                    } else {
                        item.textContent = Math.round(current) + '+';
                    }
                }, 30);
            });
        });
        
        // Show categories function
        function showCategories() {
            alert('IQBlaze Quiz Categories:\n\n🧪 Science & Logic\n   Physics, Chemistry, Biology & Logical Reasoning\n\n💻 Technology\n   Programming, AI, Cybersecurity & More\n\n🧩 Puzzles & Riddles\n   Challenge your problem-solving skills\n\n🌍 General Knowledge\n   History, Geography, Current Affairs & More\n\nVisit our homepage to start taking quizzes in these categories!');
        }
        
        // Make feature cards interactive
        document.querySelectorAll('.feature-card').forEach(card => {
            card.addEventListener('click', function() {
                const title = this.querySelector('h3').textContent;
                const description = this.querySelector('p').textContent;
                alert('IQBlaze Feature: ' + title + '\n\n' + description + '\n\nExperience this feature by taking quizzes on our platform!');
            });
            
            // Add hover effect
            card.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-10px) scale(1.02)';
                this.style.cursor = 'pointer';
            });
            
            card.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(0) scale(1)';
            });
        });
        
        // Make team member cards interactive
        document.querySelectorAll('.team-member').forEach(member => {
            member.addEventListener('click', function() {
                const name = this.querySelector('h3').textContent;
                const role = this.querySelector('p').textContent;
                alert('Team Member: ' + name + '\nRole: ' + role + '\n\nConnect with ' + name + ' on social media using the links below their profile!');
            });
            
            // Add hover effect
            member.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-5px)';
                this.style.cursor = 'pointer';
            });
            
            member.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(0)';
            });
        });
        
        // Add smooth scrolling for internal links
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
        
        // Add loading animation for navigation buttons
        document.querySelectorAll('.btn, nav a').forEach(btn => {
            btn.addEventListener('click', function(e) {
                // Don't add loading for external links
                if (this.getAttribute('target') === '_blank') return;
                if (this.getAttribute('href').startsWith('javascript:')) return;
                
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
    </script>
</body>
</html>
