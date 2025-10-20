-- =====================================================
-- IQBlaze Online Quiz System - Complete Database Setup
-- =====================================================

-- Create database if it doesn't exist
CREATE DATABASE IF NOT EXISTS register;
USE register;

-- Drop existing tables if they exist (for clean setup)
DROP TABLE IF EXISTS quiz_responses;
DROP TABLE IF EXISTS quiz_attempts;
DROP TABLE IF EXISTS questions;
DROP TABLE IF EXISTS admin_users;
DROP TABLE IF EXISTS users;

-- =====================================================
-- 1. USERS TABLE - Regular Users
-- =====================================================
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    is_active TINYINT(1) DEFAULT 1,
    total_quizzes_taken INT DEFAULT 0,
    best_score DECIMAL(5,2) DEFAULT 0.00,
    
    INDEX idx_username (username),
    INDEX idx_email (email),
    INDEX idx_active (is_active)
);

-- =====================================================
-- 2. ADMIN_USERS TABLE - Administrator Users
-- =====================================================
CREATE TABLE admin_users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    is_active TINYINT(1) DEFAULT 1,
    
    INDEX idx_username (username),
    INDEX idx_active (is_active)
);

-- =====================================================
-- 3. QUESTIONS TABLE - Quiz Questions
-- =====================================================
CREATE TABLE questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    question_text TEXT NOT NULL,
    option_a VARCHAR(500) NOT NULL,
    option_b VARCHAR(500) NOT NULL,
    option_c VARCHAR(500) NOT NULL,
    option_d VARCHAR(500) NOT NULL,
    correct_option CHAR(1) NOT NULL CHECK (correct_option IN ('A', 'B', 'C', 'D')),
    category VARCHAR(100) DEFAULT 'General Knowledge',
    difficulty_level ENUM('Easy', 'Medium', 'Hard') DEFAULT 'Medium',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    created_by INT,
    is_active TINYINT(1) DEFAULT 1,
    times_used INT DEFAULT 0,
    correct_answers INT DEFAULT 0,
    total_attempts INT DEFAULT 0,
    
    INDEX idx_category (category),
    INDEX idx_difficulty (difficulty_level),
    INDEX idx_active (is_active),
    INDEX idx_created_by (created_by),
    FOREIGN KEY (created_by) REFERENCES admin_users(id) ON DELETE SET NULL
);

-- =====================================================
-- 4. QUIZ_ATTEMPTS TABLE - User Quiz Attempts
-- =====================================================
CREATE TABLE quiz_attempts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    start_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    end_time TIMESTAMP NULL,
    total_questions INT DEFAULT 0,
    correct_answers INT DEFAULT 0,
    score DECIMAL(5,2) DEFAULT 0.00,
    time_taken INT DEFAULT 0, -- in seconds
    is_completed TINYINT(1) DEFAULT 0,
    category VARCHAR(100) DEFAULT 'Mixed',
    difficulty_level ENUM('Easy', 'Medium', 'Hard') DEFAULT 'Medium',
    
    INDEX idx_user_id (user_id),
    INDEX idx_completed (is_completed),
    INDEX idx_score (score),
    INDEX idx_start_time (start_time),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- =====================================================
-- 5. QUIZ_RESPONSES TABLE - Individual Question Responses
-- =====================================================
CREATE TABLE quiz_responses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    attempt_id INT NOT NULL,
    question_id INT NOT NULL,
    user_answer CHAR(1) NOT NULL,
    correct_answer CHAR(1) NOT NULL,
    is_correct TINYINT(1) DEFAULT 0,
    time_taken INT DEFAULT 0, -- in seconds
    answered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    INDEX idx_attempt_id (attempt_id),
    INDEX idx_question_id (question_id),
    INDEX idx_is_correct (is_correct),
    FOREIGN KEY (attempt_id) REFERENCES quiz_attempts(id) ON DELETE CASCADE,
    FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE
);

-- =====================================================
-- INSERT SAMPLE DATA
-- =====================================================

-- Insert sample admin user
INSERT INTO admin_users (username, password, email, full_name) VALUES
('admin', 'admin123', 'admin@iqblaze.com', 'System Administrator'),
('teacher1', 'teacher123', 'teacher@iqblaze.com', 'John Teacher');

-- Insert sample regular users
INSERT INTO users (username, password, email, full_name) VALUES
('student1', 'student123', 'student1@example.com', 'Alice Student'),
('student2', 'student123', 'student2@example.com', 'Bob Student'),
('testuser', 'test123', 'test@example.com', 'Test User');

-- Insert sample questions for different categories
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_option, category, difficulty_level, created_by) VALUES

-- Science & Technology Questions
('What is the chemical symbol for gold?', 'Go', 'Gd', 'Au', 'Ag', 'C', 'Science', 'Easy', 1),
('Which planet is known as the Red Planet?', 'Venus', 'Mars', 'Jupiter', 'Saturn', 'B', 'Science', 'Easy', 1),
('What does CPU stand for?', 'Central Processing Unit', 'Computer Personal Unit', 'Central Program Unit', 'Computer Processing Unit', 'A', 'Technology', 'Medium', 1),
('Which programming language is known as the "mother of all languages"?', 'Java', 'C', 'Python', 'Assembly', 'B', 'Technology', 'Medium', 1),
('What is the speed of light in vacuum?', '299,792,458 m/s', '300,000,000 m/s', '299,000,000 m/s', '298,792,458 m/s', 'A', 'Science', 'Hard', 1),

-- Mathematics Questions
('What is 15% of 200?', '25', '30', '35', '40', 'B', 'Mathematics', 'Easy', 1),
('What is the value of π (pi) to 2 decimal places?', '3.14', '3.15', '3.13', '3.16', 'A', 'Mathematics', 'Easy', 1),
('If x² = 16, what are the possible values of x?', '4 only', '-4 only', '4 and -4', '8 and -8', 'C', 'Mathematics', 'Medium', 1),
('What is the derivative of x³?', '3x²', '3x', 'x²', '3x³', 'A', 'Mathematics', 'Hard', 1),

-- History & Geography Questions
('Who was the first President of the United States?', 'Thomas Jefferson', 'George Washington', 'John Adams', 'Benjamin Franklin', 'B', 'History', 'Easy', 1),
('Which is the largest continent by area?', 'Africa', 'North America', 'Asia', 'Europe', 'C', 'Geography', 'Easy', 1),
('In which year did World War II end?', '1944', '1945', '1946', '1947', 'B', 'History', 'Medium', 1),
('What is the capital of Australia?', 'Sydney', 'Melbourne', 'Canberra', 'Brisbane', 'C', 'Geography', 'Medium', 1),
('Which empire was ruled by Julius Caesar?', 'Greek Empire', 'Roman Empire', 'Persian Empire', 'Egyptian Empire', 'B', 'History', 'Medium', 1),

-- General Knowledge Questions
('Which social media platform is known for 280-character posts?', 'Facebook', 'Instagram', 'Twitter', 'LinkedIn', 'C', 'General Knowledge', 'Easy', 1),
('What is the largest mammal in the world?', 'African Elephant', 'Blue Whale', 'Giraffe', 'Hippopotamus', 'B', 'General Knowledge', 'Easy', 1),
('Which country hosted the 2020 Summer Olympics?', 'China', 'Brazil', 'Japan', 'Russia', 'C', 'General Knowledge', 'Medium', 1),
('What is the most spoken language in the world?', 'English', 'Mandarin Chinese', 'Spanish', 'Hindi', 'B', 'General Knowledge', 'Medium', 1),
('Which vitamin is produced when skin is exposed to sunlight?', 'Vitamin A', 'Vitamin B', 'Vitamin C', 'Vitamin D', 'D', 'General Knowledge', 'Medium', 1);

-- Insert sample quiz attempts
INSERT INTO quiz_attempts (user_id, total_questions, correct_answers, score, time_taken, is_completed, category) VALUES
(1, 10, 8, 80.00, 300, 1, 'Science'),
(1, 5, 4, 80.00, 150, 1, 'Mathematics'),
(2, 10, 6, 60.00, 450, 1, 'General Knowledge'),
(3, 8, 7, 87.50, 240, 1, 'Technology');

-- =====================================================
-- CREATE VIEWS FOR ANALYTICS
-- =====================================================

-- View for question statistics
CREATE VIEW question_stats AS
SELECT 
    q.id,
    q.question_text,
    q.category,
    q.difficulty_level,
    q.times_used,
    q.correct_answers,
    q.total_attempts,
    CASE 
        WHEN q.total_attempts > 0 THEN ROUND((q.correct_answers / q.total_attempts) * 100, 2)
        ELSE 0 
    END as success_rate,
    q.created_at,
    a.username as created_by_username
FROM questions q
LEFT JOIN admin_users a ON q.created_by = a.id
WHERE q.is_active = 1;

-- View for user performance
CREATE VIEW user_performance AS
SELECT 
    u.id,
    u.username,
    u.full_name,
    COUNT(qa.id) as total_attempts,
    AVG(qa.score) as average_score,
    MAX(qa.score) as best_score,
    SUM(qa.time_taken) as total_time_spent,
    u.created_at as joined_date
FROM users u
LEFT JOIN quiz_attempts qa ON u.id = qa.user_id AND qa.is_completed = 1
GROUP BY u.id, u.username, u.full_name, u.created_at;

-- =====================================================
-- CREATE STORED PROCEDURES
-- =====================================================

DELIMITER //

-- Procedure to get random questions by category
CREATE PROCEDURE GetRandomQuestions(
    IN p_category VARCHAR(100),
    IN p_difficulty VARCHAR(10),
    IN p_limit INT
)
BEGIN
    IF p_category = 'Mixed' OR p_category = '' THEN
        IF p_difficulty = 'Mixed' OR p_difficulty = '' THEN
            SELECT * FROM questions WHERE is_active = 1 ORDER BY RAND() LIMIT p_limit;
        ELSE
            SELECT * FROM questions WHERE is_active = 1 AND difficulty_level = p_difficulty ORDER BY RAND() LIMIT p_limit;
        END IF;
    ELSE
        IF p_difficulty = 'Mixed' OR p_difficulty = '' THEN
            SELECT * FROM questions WHERE is_active = 1 AND category = p_category ORDER BY RAND() LIMIT p_limit;
        ELSE
            SELECT * FROM questions WHERE is_active = 1 AND category = p_category AND difficulty_level = p_difficulty ORDER BY RAND() LIMIT p_limit;
        END IF;
    END IF;
END //

-- Procedure to update question statistics
CREATE PROCEDURE UpdateQuestionStats(
    IN p_question_id INT,
    IN p_is_correct TINYINT
)
BEGIN
    UPDATE questions 
    SET 
        times_used = times_used + 1,
        total_attempts = total_attempts + 1,
        correct_answers = correct_answers + CASE WHEN p_is_correct = 1 THEN 1 ELSE 0 END
    WHERE id = p_question_id;
END //

DELIMITER ;

-- =====================================================
-- GRANT PERMISSIONS (if needed)
-- =====================================================
-- GRANT ALL PRIVILEGES ON register.* TO 'root'@'localhost';
-- FLUSH PRIVILEGES;

-- =====================================================
-- DISPLAY SETUP COMPLETION MESSAGE
-- =====================================================
SELECT 'Database setup completed successfully!' as message;
SELECT COUNT(*) as total_questions FROM questions;
SELECT COUNT(*) as total_users FROM users;
SELECT COUNT(*) as total_admins FROM admin_users;

-- Show sample data
SELECT 'Sample Questions:' as info;
SELECT id, LEFT(question_text, 50) as question_preview, category, difficulty_level FROM questions LIMIT 5;

SELECT 'Sample Users:' as info;
SELECT id, username, full_name, created_at FROM users;

SELECT 'Sample Admins:' as info;
SELECT id, username, full_name, created_at FROM admin_users;
