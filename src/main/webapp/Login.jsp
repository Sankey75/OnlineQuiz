<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | IQBlaze</title>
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
        
        .login-container {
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
        
        .login-left {
            flex: 1;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            padding: 60px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
        }
        
        .login-right {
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
        
        .login-form {
            width: 100%;
            max-width: 400px;
            margin: 0 auto;
        }
        
        .form-title {
            font-size: 2rem;
            margin-bottom: 10px;
            background: linear-gradient(to right, var(--primary), var(--accent));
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
        
        .password-toggle {
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--gray);
            cursor: pointer;
            transition: var(--transition);
        }
        
        .password-toggle:hover {
            color: var(--light);
        }
        
        .form-input {
            width: 100%;
            padding: 15px 45px 15px 45px;
            border: 2px solid rgba(255, 255, 255, 0.1);
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.05);
            color: var(--light);
            font-size: 1rem;
            transition: var(--transition);
        }
        
        .form-input:focus {
            outline: none;
            border-color: var(--primary);
            background: rgba(255, 255, 255, 0.08);
        }
        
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
            background: var(--primary);
            color: white;
            box-shadow: 0 4px 12px rgba(255, 107, 53, 0.3);
        }
        
        .role-option:hover:not(.active) {
            background: rgba(255, 255, 255, 0.1);
            color: var(--light);
        }
        
        .role-icon {
            font-size: 1.1rem;
        }
        
        .form-options {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }
        
        .remember-me {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #b8b8b8;
            cursor: pointer;
        }
        
        .remember-me input {
            cursor: pointer;
        }
        
        .forgot-password {
            color: var(--accent);
            text-decoration: none;
            font-size: 0.9rem;
            transition: var(--transition);
        }
        
        .forgot-password:hover {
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
        
        .btn-primary {
            background: var(--primary);
            color: white;
        }
        
        .btn-primary:hover {
            background: var(--secondary);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 107, 53, 0.4);
        }
        
        .login-links {
            display: flex;
            justify-content: space-between;
            margin-top: 20px;
        }
        
        .login-links a {
            color: var(--accent);
            text-decoration: none;
            font-size: 0.9rem;
            transition: var(--transition);
        }
        
        .login-links a:hover {
            text-decoration: underline;
        }
        
        .error-message {
            background: rgba(230, 57, 70, 0.2);
            border: 1px solid var(--danger);
            color: #ff6b6b;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
            animation: slideDown 0.3s ease;
        }
        
        .success-message {
            background: rgba(76, 201, 240, 0.2);
            border: 1px solid var(--success);
            color: #4cc9f0;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
            animation: slideDown 0.3s ease;
        }
        
        @keyframes slideDown {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        .register-prompt {
            text-align: center;
            margin-top: 30px;
            color: #b8b8b8;
        }
        
        .register-prompt a {
            color: var(--accent);
            text-decoration: none;
            font-weight: 600;
            transition: var(--transition);
        }
        
        .register-prompt a:hover {
            text-decoration: underline;
        }
        
        /* Loading Spinner */
        .spinner {
            display: none;
            width: 20px;
            height: 20px;
            border: 2px solid rgba(255, 255, 255, 0.3);
            border-radius: 50%;
            border-top-color: white;
            animation: spin 1s ease-in-out infinite;
        }
        
        @keyframes spin {
            to { transform: rotate(360deg); }
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .login-container {
                flex-direction: column;
            }
            
            .login-left {
                padding: 40px 20px;
            }
            
            .login-right {
                padding: 40px 20px;
            }
            
            .role-selection {
                flex-direction: column;
            }
            
            .login-links {
                flex-direction: column;
                gap: 10px;
                align-items: center;
            }
            
            .form-options {
                flex-direction: column;
                gap: 15px;
                align-items: flex-start;
            }
        }
    </style>
</head>
<body>
    <div class="login-container">
        <div class="login-left">
            <div class="logo">
                <i class="fas fa-bolt"></i>
                <span class="logo-text">IQBlaze</span>
            </div>
            <div class="welcome-text">Welcome Back!</div>
            <p>Continue your journey to ignite your intellect</p>
            
            <ul class="feature-list">
                <li><i class="fas fa-brain"></i> Challenge your IQ</li>
                <li><i class="fas fa-trophy"></i> Compete on leaderboards</li>
                <li><i class="fas fa-chart-line"></i> Track your progress</li>
                <li><i class="fas fa-award"></i> Earn achievements</li>
            </ul>
        </div>
        
        <div class="login-right">
            <div class="login-form">
                <h2 class="form-title">Login to IQBlaze</h2>
                <p class="form-subtitle">Select your role and enter your credentials</p>
                
                <div class="error-message" id="errorMessage" style="display: none;">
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
                
                <div class="success-message" id="successMessage" style="display: none;">
                    <i class="fas fa-check-circle"></i> <span id="successText"></span>
                </div>
                
                <form id="loginForm" method="post" action="Login">
                    <div class="form-group">
                        <label class="form-label" for="username">Username</label>
                        <div class="input-with-icon">
                            <i class="fas fa-user input-icon"></i>
                            <input type="text" id="username" name="username" class="form-input" placeholder="Enter your username" required>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label" for="password">Password</label>
                        <div class="input-with-icon">
                            <i class="fas fa-lock input-icon"></i>
                            <i class="fas fa-eye password-toggle" id="togglePassword"></i>
                            <input type="password" id="password" name="password" class="form-input" placeholder="Enter your password" required>
                        </div>
                    </div>
                    
                    <!-- Role Selection -->
                    <div class="form-group">
                        <label class="form-label">Login As</label>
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
                    
                    <div class="form-options">
                        <label class="remember-me">
                            <input type="checkbox" id="remember" name="remember">
                            <span>Remember me</span>
                        </label>
                        <a href="#" class="forgot-password">Forgot Password?</a>
                    </div>
                    
                    <button type="submit" class="btn btn-primary" id="loginBtn">
                        <span class="spinner" id="spinner"></span>
                        <span id="btnText"><i class="fas fa-sign-in-alt"></i> Login</span>
                    </button>
                </form>
                
                <div class="login-links">
                    <a href="#"><i class="fas fa-key"></i> Forgot Password?</a>
                    <a href="Register.jsp"><i class="fas fa-user-plus"></i> Create Account</a>
                </div>
                
                <div class="register-prompt">
                    Don't have an account? <a href="Register.jsp">Register now</a>
                </div>
            </div>
        </div>
    </div>

    <script>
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
                    
                    // Update form labels based on role
                    updateFormLabels(roleInput.value);
                });
            });
            
            function updateFormLabels(role) {
                const usernameLabel = document.querySelector('label[for="username"]');
                const passwordLabel = document.querySelector('label[for="password"]');
                
                if (role === 'admin') {
                    usernameLabel.textContent = 'Admin Username';
                    passwordLabel.textContent = 'Admin Password';
                } else {
                    usernameLabel.textContent = 'Username';
                    passwordLabel.textContent = 'Password';
                }
            }
            
            // Password visibility toggle
            const togglePassword = document.getElementById('togglePassword');
            const passwordInput = document.getElementById('password');
            
            togglePassword.addEventListener('click', function() {
                const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
                passwordInput.setAttribute('type', type);
                this.classList.toggle('fa-eye');
                this.classList.toggle('fa-eye-slash');
            });
            
            // Form validation and submission
            const form = document.getElementById('loginForm');
            const loginBtn = document.getElementById('loginBtn');
            const spinner = document.getElementById('spinner');
            const btnText = document.getElementById('btnText');
            const errorMessage = document.getElementById('errorMessage');
            const errorText = document.getElementById('errorText');
            const successMessage = document.getElementById('successMessage');
            const successText = document.getElementById('successText');
            
            form.addEventListener('submit', function(e) {
                const username = document.getElementById('username').value.trim();
                const password = document.getElementById('password').value.trim();
                const role = document.getElementById('role').value;
                
                // Hide messages
                errorMessage.style.display = 'none';
                successMessage.style.display = 'none';
                
                // Client-side validation
                if (!username || !password) {
                    e.preventDefault();
                    showError('Please fill in all required fields.');
                    return false;
                }
                
                // Show loading state
                loginBtn.disabled = true;
                spinner.style.display = 'inline-block';
                btnText.textContent = 'Logging in...';
                
                // Allow form submission to servlet if validation passes
                return true;
            });
            
            function showError(message) {
                errorText.textContent = message;
                errorMessage.style.display = 'block';
            }
            
            function showSuccess(message) {
                successText.textContent = message;
                successMessage.style.display = 'block';
            }
            
            function resetLoginButton() {
                loginBtn.disabled = false;
                spinner.style.display = 'none';
                btnText.textContent = 'Login';
                btnText.innerHTML = '<i class="fas fa-sign-in-alt"></i> Login';
            }
            
            // Remember me functionality
            const rememberCheckbox = document.getElementById('remember');
            
            // Check if username is stored in localStorage
            if (localStorage.getItem('rememberedUser')) {
                document.getElementById('username').value = localStorage.getItem('rememberedUser');
                rememberCheckbox.checked = true;
            }
            
            // Update localStorage when remember me is checked/unchecked
            rememberCheckbox.addEventListener('change', function() {
                const username = document.getElementById('username').value.trim();
                if (this.checked && username) {
                    localStorage.setItem('rememberedUser', username);
                } else {
                    localStorage.removeItem('rememberedUser');
                }
            });
        });
    </script>
</body>
</html>