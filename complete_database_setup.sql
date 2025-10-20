-- =====================================================
-- IQBlaze Online Quiz System - Complete Database Setup
-- =====================================================
-- This script creates all required tables and sample data
-- for the IQBlaze Online Quiz Application
-- 
-- Database: register
-- MySQL Version: 8.0+
-- =====================================================

-- Drop database if exists and create fresh
DROP DATABASE IF EXISTS register;
CREATE DATABASE register CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE register;

-- =====================================================
-- 1. USERS TABLE - Regular Users
-- =====================================================
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) DEFAULT NULL,
    full_name VARCHAR(100) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    score INT DEFAULT 0,
    total_quizzes_taken INT DEFAULT 0,
    best_score INT DEFAULT 0,
    average_score DECIMAL(5,2) DEFAULT 0.00,
    is_active TINYINT(1) DEFAULT 1,
    profile_picture VARCHAR(255) DEFAULT NULL,
    date_of_birth DATE DEFAULT NULL,
    phone_number VARCHAR(20) DEFAULT NULL,
    
    INDEX idx_username (username),
    INDEX idx_active (is_active),
    INDEX idx_score (score),
    INDEX idx_created_at (created_at)
);

-- =====================================================
-- 2. ADMIN_USERS TABLE - Administrator Users
-- =====================================================
CREATE TABLE admin_users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) DEFAULT NULL,
    full_name VARCHAR(100) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    is_active TINYINT(1) DEFAULT 1,
    role ENUM('admin', 'super_admin') DEFAULT 'admin',
    permissions JSON DEFAULT NULL,
    
    INDEX idx_username (username),
    INDEX idx_active (is_active),
    INDEX idx_role (role)
);

-- =====================================================
-- 3. CATEGORIES TABLE - Quiz Categories
-- =====================================================
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT DEFAULT NULL,
    icon VARCHAR(50) DEFAULT NULL,
    color VARCHAR(7) DEFAULT '#007bff',
    is_active TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by INT DEFAULT NULL,
    
    INDEX idx_name (name),
    INDEX idx_active (is_active),
    FOREIGN KEY (created_by) REFERENCES admin_users(id) ON DELETE SET NULL
);

-- =====================================================
-- 4. QUESTIONS TABLE - Quiz Questions
-- =====================================================
CREATE TABLE questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    question_text TEXT NOT NULL,
    option_a VARCHAR(500) NOT NULL,
    option_b VARCHAR(500) NOT NULL,
    option_c VARCHAR(500) NOT NULL,
    option_d VARCHAR(500) NOT NULL,
    correct_option CHAR(1) NOT NULL CHECK (correct_option IN ('A', 'B', 'C', 'D')),
    explanation TEXT DEFAULT NULL,
    category_id INT DEFAULT NULL,
    difficulty_level ENUM('Easy', 'Medium', 'Hard') DEFAULT 'Medium',
    points INT DEFAULT 10,
    time_limit INT DEFAULT 30, -- seconds
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    created_by INT DEFAULT NULL,
    is_active TINYINT(1) DEFAULT 1,
    usage_count INT DEFAULT 0,
    correct_count INT DEFAULT 0,
    
    INDEX idx_category (category_id),
    INDEX idx_difficulty (difficulty_level),
    INDEX idx_active (is_active),
    INDEX idx_created_by (created_by),
    FOREIGN KEY (created_by) REFERENCES admin_users(id) ON DELETE SET NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);

-- =====================================================
-- 5. QUIZZES TABLE - Quiz Templates/Sets
-- =====================================================
CREATE TABLE quizzes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT DEFAULT NULL,
    category_id INT DEFAULT NULL,
    difficulty_level ENUM('Easy', 'Medium', 'Hard', 'Mixed') DEFAULT 'Mixed',
    total_questions INT DEFAULT 10,
    time_limit INT DEFAULT 600, -- seconds (10 minutes)
    passing_score INT DEFAULT 60, -- percentage
    is_active TINYINT(1) DEFAULT 1,
    is_public TINYINT(1) DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    created_by INT DEFAULT NULL,
    
    INDEX idx_category (category_id),
    INDEX idx_difficulty (difficulty_level),
    INDEX idx_active (is_active),
    INDEX idx_public (is_public),
    FOREIGN KEY (created_by) REFERENCES admin_users(id) ON DELETE SET NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);

-- =====================================================
-- 6. QUIZ_QUESTIONS TABLE - Questions in Each Quiz
-- =====================================================
CREATE TABLE quiz_questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    quiz_id INT NOT NULL,
    question_id INT NOT NULL,
    question_order INT DEFAULT 1,
    points INT DEFAULT 10,
    
    UNIQUE KEY unique_quiz_question (quiz_id, question_id),
    INDEX idx_quiz_id (quiz_id),
    INDEX idx_question_id (question_id),
    INDEX idx_order (question_order),
    FOREIGN KEY (quiz_id) REFERENCES quizzes(id) ON DELETE CASCADE,
    FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE
);

-- =====================================================
-- 7. QUIZ_ATTEMPTS TABLE - User Quiz Attempts
-- =====================================================
CREATE TABLE quiz_attempts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    quiz_id INT DEFAULT NULL,
    start_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    end_time TIMESTAMP NULL,
    total_questions INT DEFAULT 0,
    questions_answered INT DEFAULT 0,
    correct_answers INT DEFAULT 0,
    wrong_answers INT DEFAULT 0,
    skipped_questions INT DEFAULT 0,
    total_points INT DEFAULT 0,
    max_points INT DEFAULT 0,
    score_percentage DECIMAL(5,2) DEFAULT 0.00,
    time_taken INT DEFAULT 0, -- seconds
    is_completed TINYINT(1) DEFAULT 0,
    is_passed TINYINT(1) DEFAULT 0,
    ip_address VARCHAR(45) DEFAULT NULL,
    user_agent TEXT DEFAULT NULL,
    
    INDEX idx_user_id (user_id),
    INDEX idx_quiz_id (quiz_id),
    INDEX idx_completed (is_completed),
    INDEX idx_score (score_percentage),
    INDEX idx_start_time (start_time),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (quiz_id) REFERENCES quizzes(id) ON DELETE SET NULL
);

-- =====================================================
-- 8. QUIZ_RESPONSES TABLE - Individual Question Responses
-- =====================================================
CREATE TABLE quiz_responses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    attempt_id INT NOT NULL,
    question_id INT NOT NULL,
    selected_option CHAR(1) DEFAULT NULL,
    is_correct TINYINT(1) DEFAULT 0,
    points_earned INT DEFAULT 0,
    time_taken INT DEFAULT 0, -- seconds for this question
    response_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    UNIQUE KEY unique_attempt_question (attempt_id, question_id),
    INDEX idx_attempt_id (attempt_id),
    INDEX idx_question_id (question_id),
    INDEX idx_correct (is_correct),
    FOREIGN KEY (attempt_id) REFERENCES quiz_attempts(id) ON DELETE CASCADE,
    FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE
);

-- =====================================================
-- 9. USER_ACHIEVEMENTS TABLE - User Achievements/Badges
-- =====================================================
CREATE TABLE user_achievements (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    achievement_type ENUM('first_quiz', 'perfect_score', 'speed_demon', 'quiz_master', 'category_expert', 'streak_keeper') NOT NULL,
    achievement_name VARCHAR(100) NOT NULL,
    description TEXT DEFAULT NULL,
    icon VARCHAR(50) DEFAULT NULL,
    earned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    category_id INT DEFAULT NULL,
    
    UNIQUE KEY unique_user_achievement (user_id, achievement_type, category_id),
    INDEX idx_user_id (user_id),
    INDEX idx_type (achievement_type),
    INDEX idx_earned_at (earned_at),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);

-- =====================================================
-- 10. USER_SESSIONS TABLE - Active User Sessions
-- =====================================================
CREATE TABLE user_sessions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    session_id VARCHAR(255) NOT NULL,
    ip_address VARCHAR(45) DEFAULT NULL,
    user_agent TEXT DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_activity TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    is_active TINYINT(1) DEFAULT 1,
    
    UNIQUE KEY unique_session (session_id),
    INDEX idx_user_id (user_id),
    INDEX idx_active (is_active),
    INDEX idx_last_activity (last_activity),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- =====================================================
-- INSERT SAMPLE DATA
-- =====================================================

-- Insert Categories
INSERT INTO categories (name, description, icon, color) VALUES
('Science & Technology', 'Physics, Chemistry, Biology, Computer Science', 'fas fa-flask', '#28a745'),
('Mathematics', 'Algebra, Geometry, Calculus, Statistics', 'fas fa-calculator', '#007bff'),
('General Knowledge', 'History, Geography, Current Affairs', 'fas fa-globe', '#17a2b8'),
('Programming', 'Java, Python, JavaScript, Web Development', 'fas fa-code', '#6f42c1'),
('Logic & Reasoning', 'Puzzles, Brain Teasers, Critical Thinking', 'fas fa-puzzle-piece', '#fd7e14'),
('Sports & Entertainment', 'Sports, Movies, Music, Games', 'fas fa-trophy', '#e83e8c'),
('Business & Economics', 'Finance, Marketing, Management', 'fas fa-chart-line', '#20c997'),
('Literature & Arts', 'Books, Poetry, Painting, Music', 'fas fa-book', '#6610f2');

-- Insert Admin Users
INSERT INTO admin_users (username, password, email, full_name, role) VALUES 
('admin', 'admin123', 'admin@iqblaze.com', 'System Administrator', 'super_admin'),
('quiz_admin', 'quiz123', 'quiz@iqblaze.com', 'Quiz Administrator', 'admin');

-- Insert Sample Questions - Science & Technology
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_option, explanation, category_id, difficulty_level, points) VALUES
('What is the chemical symbol for gold?', 'Go', 'Gd', 'Au', 'Ag', 'C', 'Au comes from the Latin word "aurum" meaning gold.', 1, 'Easy', 10),
('Which planet is known as the Red Planet?', 'Venus', 'Mars', 'Jupiter', 'Saturn', 'B', 'Mars appears red due to iron oxide (rust) on its surface.', 1, 'Easy', 10),
('What is the speed of light in vacuum?', '299,792,458 m/s', '300,000,000 m/s', '299,000,000 m/s', '298,792,458 m/s', 'A', 'The exact speed of light in vacuum is 299,792,458 meters per second.', 1, 'Medium', 15),
('Who developed the theory of relativity?', 'Isaac Newton', 'Albert Einstein', 'Galileo Galilei', 'Stephen Hawking', 'B', 'Albert Einstein developed both special and general theories of relativity.', 1, 'Medium', 15),
('What is the largest organ in the human body?', 'Brain', 'Liver', 'Skin', 'Heart', 'C', 'The skin is the largest organ, covering the entire body surface.', 1, 'Easy', 10);

-- Insert Sample Questions - Mathematics
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_option, explanation, category_id, difficulty_level, points) VALUES
('What is the value of π (pi) to 2 decimal places?', '3.14', '3.15', '3.13', '3.16', 'A', 'Pi is approximately 3.14159, which rounds to 3.14.', 2, 'Easy', 10),
('What is the square root of 144?', '11', '12', '13', '14', 'B', '12 × 12 = 144, so √144 = 12.', 2, 'Easy', 10),
('What is the derivative of x²?', 'x', '2x', 'x²', '2x²', 'B', 'Using the power rule: d/dx(x²) = 2x¹ = 2x.', 2, 'Medium', 15),
('What is the sum of angles in a triangle?', '90°', '180°', '270°', '360°', 'B', 'The sum of all interior angles in any triangle is always 180°.', 2, 'Easy', 10),
('What is the factorial of 5?', '60', '100', '120', '150', 'C', '5! = 5 × 4 × 3 × 2 × 1 = 120.', 2, 'Medium', 15);

-- Insert Sample Questions - General Knowledge
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_option, explanation, category_id, difficulty_level, points) VALUES
('What is the capital of France?', 'London', 'Paris', 'Berlin', 'Madrid', 'B', 'Paris is the capital and largest city of France.', 3, 'Easy', 10),
('Which is the longest river in the world?', 'Amazon', 'Nile', 'Mississippi', 'Yangtze', 'B', 'The Nile River in Africa is approximately 6,650 km long.', 3, 'Medium', 15),
('In which year did World War II end?', '1943', '1944', '1945', '1946', 'C', 'World War II ended in 1945 with the surrender of Japan.', 3, 'Medium', 15),
('How many continents are there?', '5', '6', '7', '8', 'C', 'There are 7 continents: Asia, Africa, North America, South America, Antarctica, Europe, and Australia.', 3, 'Easy', 10),
('What is the smallest country in the world?', 'Monaco', 'Vatican City', 'San Marino', 'Liechtenstein', 'B', 'Vatican City is the smallest sovereign state with an area of 0.17 square miles.', 3, 'Medium', 15);

-- Insert Sample Questions - Programming
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_option, explanation, category_id, difficulty_level, points) VALUES
('Which of the following is not a programming language?', 'Java', 'Python', 'HTML', 'C++', 'C', 'HTML is a markup language, not a programming language.', 4, 'Easy', 10),
('What does OOP stand for?', 'Object Oriented Programming', 'Open Office Protocol', 'Online Operating Platform', 'Optimized Output Processing', 'A', 'OOP stands for Object Oriented Programming.', 4, 'Easy', 10),
('Which symbol is used for comments in Java?', '//', '<!--', '#', '/*', 'A', 'In Java, // is used for single-line comments and /* */ for multi-line comments.', 4, 'Easy', 10),
('What is the default value of a boolean variable in Java?', 'true', 'false', 'null', '0', 'B', 'The default value of a boolean variable in Java is false.', 4, 'Medium', 15),
('Which method is the entry point of a Java application?', 'start()', 'main()', 'run()', 'init()', 'B', 'The main() method is the entry point of any Java application.', 4, 'Easy', 10);

-- Insert Sample Questions - Logic & Reasoning
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_option, explanation, category_id, difficulty_level, points) VALUES
('If all roses are flowers and some flowers are red, which statement is definitely true?', 'All roses are red', 'Some roses are red', 'No roses are red', 'Some roses may be red', 'D', 'We cannot conclude that roses are red, but it is possible that some roses may be red.', 5, 'Hard', 20),
('What comes next in the sequence: 2, 6, 12, 20, 30, ?', '40', '42', '44', '46', 'B', 'The differences are 4, 6, 8, 10, so the next difference is 12. 30 + 12 = 42.', 5, 'Medium', 15),
('If it takes 5 machines 5 minutes to make 5 widgets, how long does it take 100 machines to make 100 widgets?', '1 minute', '5 minutes', '20 minutes', '100 minutes', 'B', 'Each machine makes 1 widget in 5 minutes, so 100 machines make 100 widgets in 5 minutes.', 5, 'Hard', 20),
('Which number should replace the question mark: 3, 7, 15, 31, ?', '63', '65', '67', '69', 'A', 'Each number is double the previous plus 1: 3×2+1=7, 7×2+1=15, 15×2+1=31, 31×2+1=63.', 5, 'Medium', 15),
('A man is looking at a photograph. He says "Brothers and sisters I have none, but that man\'s father is my father\'s son." Who is in the photograph?', 'His son', 'His father', 'Himself', 'His brother', 'A', '"My father\'s son" is himself, so "that man\'s father" is himself, meaning the photograph shows his son.', 5, 'Hard', 20);

-- Create a sample quiz
INSERT INTO quizzes (title, description, category_id, difficulty_level, total_questions, time_limit, passing_score, created_by) VALUES
('General Knowledge Quiz', 'Test your general knowledge across various topics', 3, 'Mixed', 10, 600, 60, 1),
('Science Basics', 'Fundamental science questions for beginners', 1, 'Easy', 5, 300, 70, 1),
('Programming Fundamentals', 'Basic programming concepts and syntax', 4, 'Easy', 8, 480, 65, 1);

-- Link questions to quizzes
INSERT INTO quiz_questions (quiz_id, question_id, question_order, points) VALUES
-- General Knowledge Quiz (quiz_id = 1)
(1, 11, 1, 10), (1, 12, 2, 15), (1, 13, 3, 15), (1, 14, 4, 10), (1, 15, 5, 15),
(1, 1, 6, 10), (1, 2, 7, 10), (1, 6, 8, 10), (1, 7, 9, 10), (1, 21, 10, 15),

-- Science Basics Quiz (quiz_id = 2)
(2, 1, 1, 10), (2, 2, 2, 10), (2, 4, 3, 15), (2, 5, 4, 10), (2, 3, 5, 15),

-- Programming Fundamentals Quiz (quiz_id = 3)
(3, 16, 1, 10), (3, 17, 2, 10), (3, 18, 3, 10), (3, 19, 4, 15), (3, 20, 5, 10),
(3, 16, 6, 10), (3, 17, 7, 10), (3, 18, 8, 10);

-- Insert sample users for testing
INSERT INTO users (username, password, email, full_name) VALUES
('testuser', 'test123', 'test@example.com', 'Test User'),
('john_doe', 'john123', 'john@example.com', 'John Doe'),
('jane_smith', 'jane123', 'jane@example.com', 'Jane Smith');

-- =====================================================
-- CREATE VIEWS FOR REPORTING
-- =====================================================

-- User Statistics View
CREATE VIEW user_stats AS
SELECT 
    u.id,
    u.username,
    u.full_name,
    u.total_quizzes_taken,
    u.best_score,
    u.average_score,
    COUNT(qa.id) as total_attempts,
    AVG(qa.score_percentage) as avg_score_calculated,
    MAX(qa.score_percentage) as best_score_calculated,
    u.created_at as member_since
FROM users u
LEFT JOIN quiz_attempts qa ON u.id = qa.user_id AND qa.is_completed = 1
GROUP BY u.id;

-- Question Statistics View
CREATE VIEW question_stats AS
SELECT 
    q.id,
    q.question_text,
    c.name as category_name,
    q.difficulty_level,
    q.usage_count,
    q.correct_count,
    CASE 
        WHEN q.usage_count > 0 THEN ROUND((q.correct_count / q.usage_count) * 100, 2)
        ELSE 0 
    END as success_rate,
    q.created_at
FROM questions q
LEFT JOIN categories c ON q.category_id = c.id;

-- Quiz Performance View
CREATE VIEW quiz_performance AS
SELECT 
    qz.id as quiz_id,
    qz.title,
    c.name as category_name,
    COUNT(qa.id) as total_attempts,
    AVG(qa.score_percentage) as average_score,
    COUNT(CASE WHEN qa.is_passed = 1 THEN 1 END) as passed_attempts,
    CASE 
        WHEN COUNT(qa.id) > 0 THEN ROUND((COUNT(CASE WHEN qa.is_passed = 1 THEN 1 END) / COUNT(qa.id)) * 100, 2)
        ELSE 0 
    END as pass_rate
FROM quizzes qz
LEFT JOIN categories c ON qz.category_id = c.id
LEFT JOIN quiz_attempts qa ON qz.id = qa.quiz_id AND qa.is_completed = 1
GROUP BY qz.id;

-- =====================================================
-- CREATE STORED PROCEDURES
-- =====================================================

DELIMITER //

-- Procedure to calculate user statistics
CREATE PROCEDURE UpdateUserStats(IN user_id INT)
BEGIN
    UPDATE users u
    SET 
        total_quizzes_taken = (
            SELECT COUNT(*) FROM quiz_attempts qa 
            WHERE qa.user_id = u.id AND qa.is_completed = 1
        ),
        best_score = (
            SELECT COALESCE(MAX(qa.score_percentage), 0) FROM quiz_attempts qa 
            WHERE qa.user_id = u.id AND qa.is_completed = 1
        ),
        average_score = (
            SELECT COALESCE(AVG(qa.score_percentage), 0) FROM quiz_attempts qa 
            WHERE qa.user_id = u.id AND qa.is_completed = 1
        )
    WHERE u.id = user_id;
END //

-- Procedure to update question statistics
CREATE PROCEDURE UpdateQuestionStats(IN question_id INT)
BEGIN
    UPDATE questions q
    SET 
        usage_count = (
            SELECT COUNT(*) FROM quiz_responses qr 
            WHERE qr.question_id = q.id
        ),
        correct_count = (
            SELECT COUNT(*) FROM quiz_responses qr 
            WHERE qr.question_id = q.id AND qr.is_correct = 1
        )
    WHERE q.id = question_id;
END //

DELIMITER ;

-- =====================================================
-- CREATE TRIGGERS
-- =====================================================

DELIMITER //

-- Trigger to update question stats after quiz response
CREATE TRIGGER after_quiz_response_insert
AFTER INSERT ON quiz_responses
FOR EACH ROW
BEGIN
    CALL UpdateQuestionStats(NEW.question_id);
END //

-- Trigger to update user stats after quiz completion
CREATE TRIGGER after_quiz_attempt_update
AFTER UPDATE ON quiz_attempts
FOR EACH ROW
BEGIN
    IF NEW.is_completed = 1 AND OLD.is_completed = 0 THEN
        CALL UpdateUserStats(NEW.user_id);
    END IF;
END //

DELIMITER ;

-- =====================================================
-- FINAL SETUP VERIFICATION
-- =====================================================

-- Show all created tables
SELECT 'Database setup completed successfully!' as Status;
SELECT TABLE_NAME, TABLE_ROWS 
FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_SCHEMA = 'register' 
ORDER BY TABLE_NAME;

-- Show sample data counts
SELECT 'Sample Data Summary' as Info;
SELECT 'Categories' as Table_Name, COUNT(*) as Record_Count FROM categories
UNION ALL
SELECT 'Questions', COUNT(*) FROM questions
UNION ALL
SELECT 'Users', COUNT(*) FROM users
UNION ALL
SELECT 'Admin Users', COUNT(*) FROM admin_users
UNION ALL
SELECT 'Quizzes', COUNT(*) FROM quizzes
UNION ALL
SELECT 'Quiz Questions', COUNT(*) FROM quiz_questions;

-- =====================================================
-- USAGE INSTRUCTIONS
-- =====================================================
/*
To use this database:

1. Run this script in MySQL:
   mysql -u root -p < complete_database_setup.sql

2. Default admin credentials:
   Username: admin
   Password: admin123

3. Test user credentials:
   Username: testuser
   Password: test123

4. The database includes:
   - 25 sample questions across 5 categories
   - 3 sample quizzes
   - 3 test users
   - 2 admin users
   - Complete table structure with indexes and foreign keys
   - Views for reporting
   - Stored procedures for statistics
   - Triggers for automatic updates

5. All tables are properly indexed for performance
6. Foreign key constraints ensure data integrity
7. Sample data is included for immediate testing
*/
