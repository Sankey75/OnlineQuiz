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
    <title>Add Question - IQBlaze Admin</title>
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
            max-width: 800px;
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
            backdrop-filter: blur(10px);
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .user-badge::before {
            content: '👤';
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
        
        .admin-nav {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .nav-btn {
            background: rgba(0, 243, 255, 0.1);
            color: var(--primary);
            border: 1px solid var(--primary);
            padding: 10px 20px;
            border-radius: 25px;
            text-decoration: none;
            transition: all 0.3s;
            font-size: 0.9rem;
        }
        
        .nav-btn.active {
            background: var(--primary);
            color: var(--dark);
            box-shadow: var(--glow);
        }
        
        .nav-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 243, 255, 0.3);
        }
        
        .form-card {
            background: var(--card-bg);
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
            border: 1px solid rgba(0, 243, 255, 0.2);
            backdrop-filter: blur(10px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            position: relative;
            overflow: hidden;
        }
        
        .form-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
        }
        
        .form-group {
            margin-bottom: 25px;
        }
        
        .form-label {
            display: block;
            margin-bottom: 10px;
            font-size: 1.1rem;
            font-weight: 500;
            color: var(--primary);
        }
        
        .form-input, .form-textarea {
            width: 100%;
            background: rgba(30, 35, 70, 0.5);
            border: 1px solid rgba(0, 243, 255, 0.3);
            border-radius: 10px;
            padding: 15px;
            color: var(--light);
            font-size: 1rem;
            transition: all 0.3s;
        }
        
        .form-textarea {
            min-height: 120px;
            resize: vertical;
        }
        
        .form-input:focus, .form-textarea:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 10px rgba(0, 243, 255, 0.3);
        }
        
        .options-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 20px;
        }
        
        @media (max-width: 768px) {
            .options-grid {
                grid-template-columns: 1fr;
            }
        }
        
        .option-input {
            position: relative;
        }
        
        .option-label {
            position: absolute;
            top: -10px;
            left: 15px;
            background: var(--dark);
            padding: 0 10px;
            font-size: 0.9rem;
            color: var(--primary);
            font-weight: bold;
        }
        
        .correct-option-container {
            display: flex;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }
        
        .correct-option-buttons {
            display: flex;
            gap: 10px;
        }
        
        .option-btn {
            width: 50px;
            height: 50px;
            background: rgba(30, 35, 70, 0.5);
            border: 2px solid rgba(0, 243, 255, 0.3);
            border-radius: 10px;
            color: var(--light);
            font-size: 1.2rem;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .option-btn.selected {
            background: var(--primary);
            color: var(--dark);
            border-color: var(--primary);
            box-shadow: var(--glow);
        }
        
        .option-btn:hover {
            transform: translateY(-2px);
            border-color: var(--primary);
        }
        
        .submit-container {
            text-align: center;
            margin-top: 30px;
        }
        
        .submit-btn {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: var(--dark);
            border: none;
            padding: 15px 40px;
            font-size: 1.2rem;
            font-weight: bold;
            border-radius: 50px;
            cursor: pointer;
            transition: all 0.3s;
            letter-spacing: 1px;
            text-transform: uppercase;
            position: relative;
            overflow: hidden;
        }
        
        .submit-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.3), transparent);
            transition: left 0.5s;
        }
        
        .submit-btn:hover::before {
            left: 100%;
        }
        
        .submit-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(0, 243, 255, 0.4);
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
            
            .form-card {
                padding: 20px;
            }
        }
    </style>
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;500;700;900&display=swap" rel="stylesheet">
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
            <h1>IQ <span style="color: var(--accent)">Blaze</span> <br>ADMIN</h1>
            <p>Add new questions to the quiz database</p>
            <div class="user-info">
                <div class="user-badge">
                    <%= session.getAttribute("username") %>
                </div>
                <a href="logout" class="logout-btn">Logout</a>
            </div>
        </div>
        
        <div class="admin-nav">
            <a href="Admin.jsp" class="nav-btn">Dashboard</a>
            <a href="AddQuestion.jsp" class="nav-btn active">Add Question</a>
            <a href="ManageQuestion.jsp" class="nav-btn">Manage Questions</a>
            <a href="ViewResults.jsp" class="nav-btn">View Results</a>
        </div>
        
        <form method="post" action="AdminAddQuestionServlet" class="form-card">
            <div class="form-group">
                <label class="form-label">Question Text</label>
                <textarea name="question" class="form-textarea" placeholder="Enter the question text here..." required></textarea>
            </div>
            
            <div class="form-group">
                <label class="form-label">Answer Options</label>
                <div class="options-grid">
                    <div class="option-input">
                        <span class="option-label">Option A</span>
                        <input type="text" name="a" class="form-input" placeholder="Enter option A" required>
                    </div>
                    <div class="option-input">
                        <span class="option-label">Option B</span>
                        <input type="text" name="b" class="form-input" placeholder="Enter option B" required>
                    </div>
                    <div class="option-input">
                        <span class="option-label">Option C</span>
                        <input type="text" name="c" class="form-input" placeholder="Enter option C">
                    </div>
                    <div class="option-input">
                        <span class="option-label">Option D</span>
                        <input type="text" name="d" class="form-input" placeholder="Enter option D">
                    </div>
                </div>
            </div>
            
            <div class="form-group">
                <label class="form-label">Correct Answer</label>
                <div class="correct-option-container">
                    <span>Select the correct option:</span>
                    <div class="correct-option-buttons">
                        <div class="option-btn" data-value="A">A</div>
                        <div class="option-btn" data-value="B">B</div>
                        <div class="option-btn" data-value="C">C</div>
                        <div class="option-btn" data-value="D">D</div>
                    </div>
                    <input type="hidden" name="correct" id="correctInput" required>
                </div>
            </div>
            
            <div class="submit-container">
                <button type="submit" class="submit-btn">Add Question</button>
            </div>
        </form>
    </div>

    <script>
        // Correct answer selection
        document.addEventListener('DOMContentLoaded', function() {
            const optionButtons = document.querySelectorAll('.option-btn');
            const correctInput = document.getElementById('correctInput');
            
            optionButtons.forEach(button => {
                button.addEventListener('click', function() {
                    // Remove selected class from all buttons
                    optionButtons.forEach(btn => {
                        btn.classList.remove('selected');
                    });
                    
                    // Add selected class to clicked button
                    this.classList.add('selected');
                    
                    // Set the value in the hidden input
                    correctInput.value = this.getAttribute('data-value');
                });
            });
            
            // Form validation
            const form = document.querySelector('form');
            form.addEventListener('submit', function(e) {
                if (!correctInput.value) {
                    e.preventDefault();
                    alert('Please select the correct answer option.');
                    return false;
                }
                
                // Check if at least options A and B are filled
                const optionA = document.querySelector('input[name="a"]').value.trim();
                const optionB = document.querySelector('input[name="b"]').value.trim();
                
                if (!optionA || !optionB) {
                    e.preventDefault();
                    alert('Options A and B are required.');
                    return false;
                }
                
                return true;
            });
            
            // Add floating animation to header text
            const headerText = document.querySelector('.header h1');
            if (headerText) {
                headerText.style.animation = 'pulse 3s infinite';
            }
        });
    </script>
</body>
</html>