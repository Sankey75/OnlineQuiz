<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register | IQBlaze</title>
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
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        
        .register-container {
            display: flex;
            max-width: 1000px;
            width: 100%;
            background: rgba(255, 255, 255, 0.05);
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.3);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .register-left {
            flex: 1;
            background: linear-gradient(135deg, var(--success), var(--accent));
            padding: 60px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
        }
        
        .register-right {
            flex: 1;
            padding: 60px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        
        .logo {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 30px;
        }
        
        .logo i {
            color: var(--light);
            animation: blaze 2s infinite alternate;
        }
        
        @keyframes blaze {
            0% { transform: scale(1); }
            100% { transform: scale(1.1); text-shadow: 0 0 10px rgba(255, 255, 255, 0.7); }
        }
        
        .logo-text {
            color: var(--light);
            font-weight: 800;
        }
        
        .welcome-text {
            font-size: 1.8rem;
            margin-bottom: 20px;
            font-weight: 600;
        }
        
        .feature-list {
            list-style: none;
            margin-top: 30px;
        }
        
        .feature-list li {
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 1.1rem;
        }
        
        .feature-list i {
            color: var(--light);
            background: rgba(255, 255, 255, 0.2);
            width: 30px;
            height: 30px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .register-form {
            width: 100%;
            max-width: 400px;
            margin: 0 auto;
        }
        
        .form-title {
            font-size: 2rem;
            margin-bottom: 10px;
            background: linear-gradient(to right, var(--success), var(--accent));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .form-subtitle {
            color: #b8b8b8;
            margin-bottom: 30px;
        }
        
        .form-group {
            margin-bottom: 25px;
            text-align: left;
        }
        
        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: #e0e0e0;
        }
        
        .input-with-icon {
            position: relative;
        }
        
        .input-icon {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gray);
        }
        
        .form-input {
            width: 100%;
            padding: 15px 15px 15px 45px;
            border: 2px solid rgba(255, 255, 255, 0.1);
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.05);
            color: var(--light);
            font-size: 1rem;
            transition: var(--transition);
        }
        
        .form-input:focus {
            outline: none;
            border-color: var(--success);
            background: rgba(255, 255, 255, 0.08);
        }
        
        .password-strength {
            margin-top: 5px;
            font-size: 0.9rem;
            height: 20px;
        }
        
        .strength-weak { color: var(--danger); }
        .strength-medium { color: var(--warning); }
        .strength-strong { color: var(--success); }
        
        /* Role Selection Styles */
        .role-selection {
            display: flex;
            gap: 10px;
            margin-bottom: 25px;
            background: rgba(255, 255, 255, 0.05);
            border-radius: 10px;
            padding: 5px;
            border: 2px solid rgba(255, 255, 255, 0.1);
        }
        
        .role-option {
            flex: 1;
            padding: 12px 20px;
            border-radius: 8px;
            background: transparent;
            border: none;
            color: #b8b8b8;
            cursor: pointer;
            transition: var(--transition);
            text-align: center;
            font-weight: 500;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        
        .role-option.active {
            background: var(--success);
            color: white;
            box-shadow: 0 4px 12px rgba(76, 201, 240, 0.3);
        }
        
        .role-option:hover:not(.active) {
            background: rgba(255, 255, 255, 0.1);
            color: var(--light);
        }
        
        .role-icon {
            font-size: 1.1rem;
        }
        
        .terms-group {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            margin-bottom: 25px;
        }
        
        .terms-group input {
            margin-top: 3px;
        }
        
        .terms-text {
            font-size: 0.9rem;
            color: #b8b8b8;
        }
        
        .terms-text a {
            color: var(--accent);
            text-decoration: none;
        }
        
        .terms-text a:hover {
            text-decoration: underline;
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
            justify-content: center;
            gap: 8px;
            text-decoration: none;
            width: 100%;
            font-size: 1.1rem;
        }
        
        .btn-success {
            background: var(--success);
            color: white;
        }
        
        .btn-success:hover {
            background: #3ab0d6;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(76, 201, 240, 0.4);
        }
        
        .error-message {
            background: rgba(230, 57, 70, 0.2);
            border: 1px solid var(--danger);
            color: #ff6b6b;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
        }
        
        .success-message {
            background: rgba(76, 201, 240, 0.2);
            border: 1px solid var(--success);
            color: #4cc9f0;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
        }
        
        .login-prompt {
            text-align: center;
            margin-top: 30px;
            color: #b8b8b8;
        }
        
        .login-prompt a {
            color: var(--accent);
            text-decoration: none;
            font-weight: 600;
            transition: var(--transition);
        }
        
        .login-prompt a:hover {
            text-decoration: underline;
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .register-container {
                flex-direction: column;
            }
            
            .register-left {
                padding: 40px 20px;
            }
            
            .register-right {
                padding: 40px 20px;
            }
            
            .role-selection {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <div class="register-container">
        <div class="register-left">
            <div class="logo">
                <i class="fas fa-bolt"></i>
                <span class="logo-text">IQBlaze</span>
            </div>
            <div class="welcome-text">Join IQBlaze Today!</div>
            <p>Start your journey to ignite your intellect</p>
            
            <ul class="feature-list">
                <li><i class="fas fa-user-plus"></i> Create your account</li>
                <li><i class="fas fa-brain"></i> Access premium quizzes</li>
                <li><i class="fas fa-trophy"></i> Join the leaderboard</li>
                <li><i class="fas fa-chart-line"></i> Track your IQ growth</li>
            </ul>
        </div>
        
        <div class="register-right">
            <div class="register-form">
                <h2 class="form-title">Create Account</h2>
                <p class="form-subtitle">Join thousands of users testing their IQ</p>
                
                <div id="errorMessage" class="error-message" style="display: none;">
                    <i class="fas fa-exclamation-circle"></i> <span id="errorText"></span>
                </div>
                
                <%-- Server-side error display --%>
                <% String error = request.getParameter("error"); %>
                <% if (error != null && !error.trim().isEmpty()) { %>
                <div class="error-message" style="display: block;">
                    <i class="fas fa-exclamation-circle"></i> <%= error %>
                </div>
                <% } %>
                
                <%-- Server-side success display --%>
                <% String success = request.getParameter("success"); %>
                <% if (success != null && !success.trim().isEmpty()) { %>
                <div class="success-message" style="display: block;">
                    <i class="fas fa-check-circle"></i> <%= success %>
                </div>
                <% } %>
                
                <div id="successMessage" class="success-message" style="display: none;">
                    <i class="fas fa-check-circle"></i> <span id="successText"></span>
                </div>
                
                <form method="post" action="Register" id="registerForm">
                    <div class="form-group">
                        <label class="form-label" for="username">Username</label>
                        <div class="input-with-icon">
                            <i class="fas fa-user input-icon"></i>
                            <input type="text" id="username" name="username" class="form-input" placeholder="Choose a username" required>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="password">Password</label>
                        <div class="input-with-icon">
                            <i class="fas fa-lock input-icon"></i>
                            <input type="password" id="password" name="password" class="form-input" placeholder="Create a strong password" required>
                        </div>
                        <div class="password-strength" id="passwordStrength"></div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="confirmPassword">Confirm Password</label>
                        <div class="input-with-icon">
                            <i class="fas fa-lock input-icon"></i>
                            <input type="password" id="confirmPassword" name="confirmPassword" class="form-input" placeholder="Confirm your password" required>
                        </div>
                    </div>
                    
                    <!-- Role Selection - Added after password field -->
                    <div class="form-group">
                        <label class="form-label">Account Type</label>
                        <div class="role-selection">
                            <button type="button" class="role-option active" data-role="user">
                                <i class="fas fa-user role-icon"></i> User
                            </button>
                            <button type="button" class="role-option" data-role="admin">
                                <i class="fas fa-crown role-icon"></i> Admin
                            </button>
                        </div>
                        <input type="hidden" id="role" name="role" value="user">
                    </div>
                    
                    <div class="terms-group">
                        <input type="checkbox" id="terms" name="terms" required>
                        <label for="terms" class="terms-text">
                            I agree to the <a href="#">Terms of Service</a> and <a href="#">Privacy Policy</a>
                        </label>
                    </div>
                    
                    <button type="submit" class="btn btn-success">
                        <i class="fas fa-user-plus"></i> Create Account
                    </button>
                </form>
                
                <div class="login-prompt">
                    Already have an account? <a href="Login.jsp">Login here</a>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Password strength indicator
        const passwordInput = document.getElementById('password');
        const strengthIndicator = document.getElementById('passwordStrength');
        
        passwordInput.addEventListener('input', function() {
            const password = this.value;
            let strength = 0;
            let message = '';
            let className = '';
            
            if (password.length >= 8) strength++;
            if (password.match(/[a-z]/) && password.match(/[A-Z]/)) strength++;
            if (password.match(/\d/)) strength++;
            if (password.match(/[^a-zA-Z\d]/)) strength++;
            
            switch(strength) {
                case 0:
                case 1:
                    message = 'Weak password';
                    className = 'strength-weak';
                    break;
                case 2:
                case 3:
                    message = 'Medium strength';
                    className = 'strength-medium';
                    break;
                case 4:
                    message = 'Strong password';
                    className = 'strength-strong';
                    break;
            }
            
            strengthIndicator.textContent = message;
            strengthIndicator.className = 'password-strength ' + className;
        });
        
        // Role selection functionality
        document.addEventListener('DOMContentLoaded', function() {
            const roleOptions = document.querySelectorAll('.role-option');
            const roleInput = document.getElementById('role');
            
            roleOptions.forEach(option => {
                option.addEventListener('click', function() {
                    // Remove active class from all options
                    roleOptions.forEach(opt => opt.classList.remove('active'));
                    
                    // Add active class to clicked option
                    this.classList.add('active');
                    
                    // Update hidden input value
                    roleInput.value = this.getAttribute('data-role');
                    
                    // Show admin registration note if admin is selected
                    showAdminNote(roleInput.value);
                });
            });
            
            function showAdminNote(role) {
                // Remove existing admin note if present
                const existingNote = document.getElementById('adminNote');
                if (existingNote) {
                    existingNote.remove();
                }
                
                if (role === 'admin') {
                    const roleGroup = document.querySelector('.role-selection').parentElement;
                    const note = document.createElement('div');
                    note.id = 'adminNote';
                    note.style.color = 'var(--warning)';
                    note.style.fontSize = '0.85rem';
                    note.style.marginTop = '8px';
                    note.innerHTML = '<i class="fas fa-info-circle"></i> Admin accounts require additional verification';
                    roleGroup.appendChild(note);
                }
            }
        });
        
        // Form validation
        document.getElementById('registerForm').addEventListener('submit', function(e) {
            const username = document.getElementById('username').value;
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;
            const role = document.getElementById('role').value;
            const terms = document.getElementById('terms').checked;
            
            // Hide previous messages
            document.getElementById('errorMessage').style.display = 'none';
            document.getElementById('successMessage').style.display = 'none';
            
            // Validation
            if (username.length < 3) {
                e.preventDefault();
                showError('Username must be at least 3 characters long');
                return false;
            }
            
            if (password.length < 6) {
                e.preventDefault();
                showError('Password must be at least 6 characters long');
                return false;
            }
            
            if (password !== confirmPassword) {
                e.preventDefault();
                showError('Passwords do not match!');
                return false;
            }
            
            if (!terms) {
                e.preventDefault();
                showError('Please agree to the Terms of Service and Privacy Policy');
                return false;
            }
            
            // If validation passes, allow form submission to servlet
            return true;
        });
        
        function showError(message) {
            const errorDiv = document.getElementById('errorMessage');
            document.getElementById('errorText').textContent = message;
            errorDiv.style.display = 'block';
        }
        
        function showSuccess(message) {
            const successDiv = document.getElementById('successMessage');
            document.getElementById('successText').textContent = message;
            successDiv.style.display = 'block';
        }
    </script>
</body>
</html>