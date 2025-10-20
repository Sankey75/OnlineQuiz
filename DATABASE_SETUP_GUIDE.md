# IQBlaze Database Setup Guide

## 🚀 Quick Setup Instructions

### Step 1: Start MySQL Server
- **XAMPP Users**: Open XAMPP Control Panel → Start MySQL
- **Standalone MySQL**: Run `net start mysql` in Command Prompt (as Administrator)
- **Mac/Linux**: Run `sudo service mysql start`

### Step 2: Create Database
Open MySQL Command Line or phpMyAdmin and run:
```sql
CREATE DATABASE register;
USE register;
```

### Step 3: Run Database Setup Script
Execute the complete database setup script:
```bash
mysql -u root -p register < database_setup_complete.sql
```

Or copy and paste the contents of `database_setup_complete.sql` into phpMyAdmin SQL tab.

### Step 4: Verify Setup
1. Visit: `http://localhost:8080/OnlineQuiz/test-database-connection.jsp`
2. Check that all connections are successful
3. Verify sample data is loaded

## 📊 Database Structure

### Tables Created:
- **users** - Regular user accounts
- **admin_users** - Administrator accounts  
- **questions** - Quiz questions with answers
- **quiz_attempts** - User quiz attempt records
- **quiz_responses** - Individual question responses

### Sample Data Included:
- ✅ **20 Sample Questions** across multiple categories
- ✅ **3 Sample Users** (student1, student2, testuser)
- ✅ **2 Sample Admins** (admin, teacher1)
- ✅ **Sample Quiz Attempts** with scores

## 🔧 Default Login Credentials

### Admin Accounts:
- **Username**: `admin` | **Password**: `admin123`
- **Username**: `teacher1` | **Password**: `teacher123`

### User Accounts:
- **Username**: `student1` | **Password**: `student123`
- **Username**: `student2` | **Password**: `student123`
- **Username**: `testuser` | **Password**: `test123`

## 🎯 Question Categories Available:
- **Science** (5 questions)
- **Technology** (4 questions) 
- **Mathematics** (4 questions)
- **History** (3 questions)
- **Geography** (2 questions)
- **General Knowledge** (5 questions)

## 🔍 Testing Your Setup

### 1. Database Connection Test:
```
http://localhost:8080/OnlineQuiz/test-database-connection.jsp
```

### 2. ManageQuestions Page:
```
http://localhost:8080/OnlineQuiz/ManageQuestions.jsp
```

### 3. Add Questions Page:
```
http://localhost:8080/OnlineQuiz/AddQuestion.jsp
```

## 🛠️ Troubleshooting

### Common Issues:

**1. "Database connection failed"**
- Check if MySQL server is running
- Verify credentials in DBUtil.java (root/root)
- Ensure database "register" exists

**2. "Table doesn't exist"**
- Run the complete SQL setup script
- Check if all tables were created successfully

**3. "No questions found"**
- Verify sample data was inserted
- Check if questions table has records

**4. "Access denied"**
- Check MySQL username/password
- Ensure user has proper permissions

### Database Configuration:
```java
// DBUtil.java settings
URL: "jdbc:mysql://localhost:3306/register"
USER: "root"
PASS: "root"
```

## 📈 Advanced Features

### Views Created:
- **question_stats** - Question performance analytics
- **user_performance** - User performance metrics

### Stored Procedures:
- **GetRandomQuestions()** - Get random questions by category/difficulty
- **UpdateQuestionStats()** - Update question usage statistics

## 🎉 Success Indicators

When setup is complete, you should see:
- ✅ Database connection successful
- ✅ All tables created with proper structure
- ✅ Sample questions loaded and visible
- ✅ ManageQuestions.jsp displays question list
- ✅ Add/Edit/Delete functionality working

## 📞 Need Help?

If you encounter issues:
1. Check the test-database-connection.jsp page for detailed error messages
2. Verify MySQL server is running and accessible
3. Ensure all SQL scripts executed without errors
4. Check server logs for detailed error information

---

**🎯 Your IQBlaze quiz system is now ready to use!**
