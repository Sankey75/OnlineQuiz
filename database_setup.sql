-- IQBlaze Online Quiz System Database Setup
-- Run this script in MySQL to create the required database and tables

-- Create database if it doesn't exist
CREATE DATABASE IF NOT EXISTS register;
USE register;

-- Create users table for regular users
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    score INT DEFAULT 0,
    is_active TINYINT(1) DEFAULT 1,
    last_login TIMESTAMP NULL,
    INDEX idx_username (username),
    INDEX idx_active (is_active)
);

-- Create admin_users table for administrators
CREATE TABLE IF NOT EXISTS admin_users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active TINYINT(1) DEFAULT 1,
    last_login TIMESTAMP NULL,
    INDEX idx_username (username),
    INDEX idx_active (is_active)
);

-- Create questions table for quiz questions
CREATE TABLE IF NOT EXISTS questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    question_text TEXT NOT NULL,
    option_a VARCHAR(255) NOT NULL,
    option_b VARCHAR(255) NOT NULL,
    option_c VARCHAR(255) NOT NULL,
    option_d VARCHAR(255) NOT NULL,
    correct_option CHAR(1) NOT NULL CHECK (correct_option IN ('A', 'B', 'C', 'D')),
    category VARCHAR(100) DEFAULT 'General',
    difficulty_level ENUM('Easy', 'Medium', 'Hard') DEFAULT 'Medium',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by INT,
    is_active TINYINT(1) DEFAULT 1,
    INDEX idx_category (category),
    INDEX idx_difficulty (difficulty_level),
    INDEX idx_active (is_active),
    FOREIGN KEY (created_by) REFERENCES admin_users(id) ON DELETE SET NULL
);

-- Create quiz_attempts table to track user quiz attempts
CREATE TABLE IF NOT EXISTS quiz_attempts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    start_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    end_time TIMESTAMP NULL,
    total_questions INT DEFAULT 0,
    correct_answers INT DEFAULT 0,
    score_percentage DECIMAL(5,2) DEFAULT 0.00,
    is_completed TINYINT(1) DEFAULT 0,
    INDEX idx_user_id (user_id),
    INDEX idx_completed (is_completed),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Create quiz_responses table to track individual question responses
CREATE TABLE IF NOT EXISTS quiz_responses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    attempt_id INT NOT NULL,
    question_id INT NOT NULL,
    selected_option CHAR(1) NOT NULL,
    is_correct TINYINT(1) DEFAULT 0,
    response_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_attempt_id (attempt_id),
    INDEX idx_question_id (question_id),
    FOREIGN KEY (attempt_id) REFERENCES quiz_attempts(id) ON DELETE CASCADE,
    FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE
);

-- Insert sample admin user (password: admin123)
INSERT INTO admin_users (username, password) VALUES 
('admin', 'admin123') 
ON DUPLICATE KEY UPDATE username=username;

-- Insert sample questions
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_option, category, difficulty_level) VALUES
('What is the capital of France?', 'London', 'Paris', 'Berlin', 'Madrid', 'B', 'Geography', 'Easy'),
('Which planet is known as the Red Planet?', 'Venus', 'Mars', 'Jupiter', 'Saturn', 'B', 'Science', 'Easy'),
('What is the largest mammal in the world?', 'Elephant', 'Blue Whale', 'Giraffe', 'Polar Bear', 'B', 'Science', 'Medium'),
('Who painted the Mona Lisa?', 'Vincent van Gogh', 'Pablo Picasso', 'Leonardo da Vinci', 'Michelangelo', 'C', 'Art', 'Medium'),
('What is the chemical symbol for gold?', 'Go', 'Gd', 'Au', 'Ag', 'C', 'Science', 'Medium'),
('Which language is primarily spoken in Brazil?', 'Spanish', 'Portuguese', 'French', 'English', 'B', 'Geography', 'Easy'),
('What is the smallest prime number?', '0', '1', '2', '3', 'C', 'Mathematics', 'Easy'),
('Which element has the atomic number 1?', 'Helium', 'Hydrogen', 'Oxygen', 'Carbon', 'B', 'Science', 'Easy'),
('How many continents are there on Earth?', '5', '6', '7', '8', 'C', 'Geography', 'Easy'),
('What year did World War II end?', '1943', '1944', '1945', '1946', 'C', 'History', 'Medium')
ON DUPLICATE KEY UPDATE question_text=question_text;

-- Display success message
SELECT 'Database setup completed successfully!' as Status;
SELECT COUNT(*) as 'Total Questions' FROM questions;
SELECT COUNT(*) as 'Admin Users' FROM admin_users;
