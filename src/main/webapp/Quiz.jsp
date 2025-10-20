<%@ page session="true" %>
<%@ page import="java.util.*" %>
<%
    // Check if user is logged in
    String username = (String) session.getAttribute("username");
    String role = (String) session.getAttribute("role");
    if (username == null || !"user".equals(role)) {
        response.sendRedirect("Login.jsp");
        return;
    }
    
    // Get selected category from parameter
    String selectedCategory = request.getParameter("category");
    if (selectedCategory == null) selectedCategory = "General Knowledge";
    
    // Initialize category-specific quiz questions and answers
    String[][] questions = {};
    String categoryTitle = "";
    String categoryDescription = "";
    
    if ("Science & Logic".equals(selectedCategory)) {
        categoryTitle = "Science & Logic Quiz";
        categoryDescription = "Physics, Chemistry, Biology & Logical Reasoning";
        questions = new String[][] {
            {"What is the chemical symbol for water?", "H2O", "CO2", "NaCl", "O2", "1"},
            {"Which organ in the human body produces insulin?", "Liver", "Pancreas", "Kidney", "Heart", "2"},
            {"What is the speed of light in vacuum?", "300,000 km/s", "150,000 km/s", "450,000 km/s", "600,000 km/s", "1"},
            {"Which element has the atomic number 6?", "Oxygen", "Carbon", "Nitrogen", "Hydrogen", "2"},
            {"What is the powerhouse of the cell?", "Nucleus", "Ribosome", "Mitochondria", "Golgi apparatus", "3"},
            {"If all roses are flowers and some flowers fade quickly, what can we conclude?", "All roses fade quickly", "Some roses may fade quickly", "No roses fade quickly", "Cannot determine", "2"},
            {"What is the pH of pure water?", "6", "7", "8", "9", "2"},
            {"Which law states that energy cannot be created or destroyed?", "Newton's First Law", "Law of Conservation of Energy", "Ohm's Law", "Boyle's Law", "2"},
            {"What is the smallest unit of matter?", "Molecule", "Atom", "Electron", "Proton", "2"},
            {"In logic, what is the contrapositive of 'If P then Q'?", "If Q then P", "If not P then not Q", "If not Q then not P", "P and Q", "3"}
        };
    } else if ("Technology".equals(selectedCategory)) {
        categoryTitle = "Technology Quiz";
        categoryDescription = "Programming, AI, Cybersecurity & More";
        questions = new String[][] {
            {"What does HTML stand for?", "Hyper Text Markup Language", "High Tech Modern Language", "Home Tool Markup Language", "Hyperlink Text Management Language", "1"},
            {"Which programming language is known as the 'mother of all languages'?", "Java", "C", "Python", "Assembly", "2"},
            {"What does AI stand for?", "Automated Intelligence", "Artificial Intelligence", "Advanced Integration", "Algorithmic Interface", "2"},
            {"Which protocol is used for secure web browsing?", "HTTP", "HTTPS", "FTP", "SMTP", "2"},
            {"What is the binary representation of decimal 8?", "1000", "1001", "1010", "1100", "1"},
            {"Which company developed the Java programming language?", "Microsoft", "Sun Microsystems", "Google", "Apple", "2"},
            {"What does SQL stand for?", "Structured Query Language", "Simple Query Language", "Standard Query Language", "System Query Language", "1"},
            {"Which type of attack involves tricking users into revealing sensitive information?", "DDoS", "Phishing", "Malware", "Ransomware", "2"},
            {"What is the main purpose of a firewall?", "Speed up internet", "Block unauthorized access", "Store data", "Run applications", "2"},
            {"Which algorithm is commonly used for encryption?", "Bubble Sort", "AES", "Quick Sort", "Binary Search", "2"}
        };
    } else if ("Puzzles & Riddles".equals(selectedCategory)) {
        categoryTitle = "Puzzles & Riddles Quiz";
        categoryDescription = "Challenge your problem-solving skills";
        questions = new String[][] {
            {"I am not alive, but I grow; I don't have lungs, but I need air. What am I?", "Plant", "Fire", "Cloud", "Wind", "2"},
            {"What comes next in the sequence: 2, 6, 12, 20, 30, ?", "40", "42", "44", "46", "2"},
            {"A man lives on the 20th floor. Every day he takes the elevator down to ground floor. When he comes back, he takes the elevator to the 10th floor and walks the rest. Why?", "Exercise", "He's short", "Elevator is broken", "Saves money", "2"},
            {"If you have me, you want to share me. If you share me, you haven't got me. What am I?", "Money", "Secret", "Food", "Time", "2"},
            {"What is the missing number: 1, 1, 2, 3, 5, 8, ?", "11", "13", "15", "17", "2"},
            {"I have cities, but no houses. I have mountains, but no trees. I have water, but no fish. What am I?", "Planet", "Map", "Picture", "Dream", "2"},
            {"What weighs more: a pound of feathers or a pound of gold?", "Feathers", "Gold", "They weigh the same", "Cannot determine", "3"},
            {"A farmer has 17 sheep. All but 9 die. How many sheep are left?", "8", "9", "17", "0", "2"},
            {"What can travel around the world while staying in a corner?", "Ant", "Stamp", "Coin", "Dust", "2"},
            {"If it takes 5 machines 5 minutes to make 5 widgets, how long would it take 100 machines to make 100 widgets?", "100 minutes", "20 minutes", "5 minutes", "1 minute", "3"}
        };
    } else {
        // General Knowledge (default)
        categoryTitle = "General Knowledge Quiz";
        categoryDescription = "History, Geography, Current Affairs & More";
        questions = new String[][] {
            {"What is the capital of France?", "Paris", "London", "Berlin", "Madrid", "1"},
            {"Which is the largest ocean on Earth?", "Atlantic", "Pacific", "Indian", "Arctic", "2"},
            {"Who wrote 'Romeo and Juliet'?", "Charles Dickens", "William Shakespeare", "Jane Austen", "Mark Twain", "2"},
            {"In which year did World War II end?", "1943", "1944", "1945", "1946", "3"},
            {"What is the currency of Japan?", "Yuan", "Yen", "Won", "Rupee", "2"},
            {"Which planet is closest to the Sun?", "Venus", "Mercury", "Earth", "Mars", "2"},
            {"Who painted the Mona Lisa?", "Vincent van Gogh", "Pablo Picasso", "Leonardo da Vinci", "Michelangelo", "3"},
            {"What is the tallest mountain in the world?", "K2", "Mount Everest", "Kangchenjunga", "Makalu", "2"},
            {"Which country is known as the Land of the Rising Sun?", "China", "Japan", "Thailand", "South Korea", "2"},
            {"What is the largest continent by area?", "Africa", "Asia", "North America", "Europe", "2"}
        };
    }
    
    // Get current question index from request parameter
    int currentQuestion = 1;
    try {
        String qParam = request.getParameter("q");
        if (qParam != null) {
            currentQuestion = Integer.parseInt(qParam);
            if (currentQuestion < 1 || currentQuestion > 10) currentQuestion = 1;
        }
    } catch (Exception e) {
        currentQuestion = 1;
    }
    
    // Calculate previous and next question numbers
    int prevQuestion = (currentQuestion > 1) ? currentQuestion - 1 : 1;
    int nextQuestion = (currentQuestion < 10) ? currentQuestion + 1 : 10;
    
    // Initialize or retrieve score from session
    Integer score = (Integer) session.getAttribute("quizScore");
    if (score == null) {
        score = 0;
        session.setAttribute("quizScore", score);
    }
    
    // Process answer if submitted
    if ("POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("answer") != null) {
        String submittedAnswer = request.getParameter("answer");
        String correctAnswer = questions[currentQuestion-1][5];
        
        if (submittedAnswer.equals(correctAnswer)) {
            score++;
            session.setAttribute("quizScore", score);
        }
        
        // Redirect to next question or results
        if (currentQuestion < 10) {
            response.sendRedirect("Quiz.jsp?q=" + (currentQuestion + 1));
            return;
        } else {
            response.sendRedirect("Result.jsp");
            return;
        }
    }
    
    // Get current question data
    String[] currentQuestionData = questions[currentQuestion - 1];
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quiz - Question <%= currentQuestion %> | IQBlaze</title>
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
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .header {
            background: rgba(0, 0, 0, 0.7);
            backdrop-filter: blur(10px);
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 30px;
            text-align: center;
        }
        
        .logo {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 10px;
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
        
        .category-info {
            margin: 15px 0;
            text-align: center;
        }
        
        .category-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary);
            margin-bottom: 5px;
        }
        
        .category-description {
            font-size: 1rem;
            color: var(--accent);
            opacity: 0.9;
        }
        
        .quiz-info {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 15px;
        }
        
        .question-counter {
            background: var(--primary);
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: 600;
        }
        
        .score-display {
            background: var(--success);
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: 600;
        }
        
        .quiz-container {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            margin-bottom: 30px;
        }
        
        .question {
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 30px;
            text-align: center;
            color: var(--light);
        }
        
        .options {
            display: grid;
            gap: 15px;
            margin-bottom: 30px;
        }
        
        .option {
            background: rgba(255, 255, 255, 0.1);
            border: 2px solid transparent;
            border-radius: 12px;
            padding: 20px;
            cursor: pointer;
            transition: var(--transition);
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .option:hover {
            background: rgba(255, 255, 255, 0.2);
            border-color: var(--accent);
            transform: translateY(-2px);
        }
        
        .option input[type="radio"] {
            width: 20px;
            height: 20px;
            accent-color: var(--accent);
        }
        
        .option-text {
            font-size: 1.1rem;
            font-weight: 500;
        }
        
        .submit-btn {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: white;
            border: none;
            padding: 15px 40px;
            border-radius: 50px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition);
            display: block;
            margin: 0 auto;
            box-shadow: 0 4px 15px rgba(255, 107, 53, 0.3);
        }
        
        .submit-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(255, 107, 53, 0.4);
        }
        
        .navigation {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 20px;
        }
        
        .nav-btn {
            background: var(--gray);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 25px;
            text-decoration: none;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        
        .nav-btn:hover {
            background: var(--accent);
            transform: translateY(-2px);
        }
        
        .nav-btn.disabled {
            opacity: 0.5;
            cursor: not-allowed;
        }
        
        .progress-bar {
            width: 100%;
            height: 8px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 4px;
            overflow: hidden;
            margin: 20px 0;
        }
        
        .progress-fill {
            height: 100%;
            background: linear-gradient(90deg, var(--primary), var(--accent));
            width: <%= (currentQuestion * 10) %>%;
            transition: width 0.3s ease;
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
            <div class="category-info">
                <h2 class="category-title"><%= categoryTitle %></h2>
                <p class="category-description"><%= categoryDescription %></p>
            </div>
            <div class="quiz-info">
                <div class="question-counter">
                    Question <%= currentQuestion %> of 10
                </div>
                <div class="score-display">
                    Score: <%= score %>/10
                </div>
            </div>
            <div class="progress-bar">
                <div class="progress-fill"></div>
            </div>
        </div>
        
        <div class="quiz-container">
            <form method="post" action="Quiz.jsp?q=<%= currentQuestion %>&category=<%= java.net.URLEncoder.encode(selectedCategory, "UTF-8") %>">
                <div class="question">
                    <%= currentQuestionData[0] %>
                </div>
                
                <div class="options">
                    <label class="option">
                        <input type="radio" name="answer" value="1" required>
                        <span class="option-text">A) <%= currentQuestionData[1] %></span>
                    </label>
                    
                    <label class="option">
                        <input type="radio" name="answer" value="2" required>
                        <span class="option-text">B) <%= currentQuestionData[2] %></span>
                    </label>
                    
                    <label class="option">
                        <input type="radio" name="answer" value="3" required>
                        <span class="option-text">C) <%= currentQuestionData[3] %></span>
                    </label>
                    
                    <label class="option">
                        <input type="radio" name="answer" value="4" required>
                        <span class="option-text">D) <%= currentQuestionData[4] %></span>
                    </label>
                </div>
                
                <button type="submit" class="submit-btn">
                    <% if (currentQuestion < 10) { %>
                        Next Question <i class="fas fa-arrow-right"></i>
                    <% } else { %>
                        Finish Quiz <i class="fas fa-check"></i>
                    <% } %>
                </button>
            </form>
        </div>
        
        <div class="navigation">
            <a href="User.jsp" class="nav-btn">
                <i class="fas fa-home"></i> Dashboard
            </a>
            <a href="javascript:logout()" class="nav-btn">
                <i class="fas fa-sign-out-alt"></i> Logout
            </a>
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
