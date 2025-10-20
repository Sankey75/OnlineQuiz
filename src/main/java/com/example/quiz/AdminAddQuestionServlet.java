package com.example.quiz;

import com.example.quiz.DBUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

@WebServlet({"/Admin/AddQuestion", "/AdminAddQuestionServlet"})
public class AdminAddQuestionServlet extends HttpServlet {
    
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            resp.sendRedirect(req.getContextPath() + "/Login.jsp");
            return;
        }
        
        
        PrintWriter out = resp.getWriter();
        
        out.println(renderFuturisticForm(req.getContextPath()));
    }
    
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        if (session == null || !"admin".equals(session.getAttribute("role"))) {
            resp.sendRedirect(req.getContextPath() + "/Login.jsp");
            return;
        }

        String action = req.getParameter("action");

        if ("delete".equals(action)) {
            // Handle delete operation
            String questionId = req.getParameter("questionId");
            try (Connection con = DBUtil.getConnection()) {
                String sql = "DELETE FROM questions WHERE id = ?";
                try (PreparedStatement ps = con.prepareStatement(sql)) {
                    ps.setInt(1, Integer.parseInt(questionId));
                    int rowsAffected = ps.executeUpdate();
                    
                    if (rowsAffected > 0) {
                        resp.sendRedirect(req.getContextPath() + "/ManageQuestions.jsp?msg=deleted");
                    } else {
                        resp.sendRedirect(req.getContextPath() + "/ManageQuestions.jsp?msg=error");
                    }
                }
            } catch (SQLException e) {
                e.printStackTrace();
                resp.sendRedirect(req.getContextPath() + "/ManageQuestions.jsp?msg=error");
            }
        } else {
            // Handle add operation (existing code)
            String question = req.getParameter("question");
            String a = req.getParameter("a");
            String b = req.getParameter("b");
            String c = req.getParameter("c");
            String d = req.getParameter("d");
            String correct = req.getParameter("correct");

            try (Connection con = DBUtil.getConnection()) {
                String sql = "INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_option) VALUES (?,?,?,?,?,?)";
                try (PreparedStatement ps = con.prepareStatement(sql)) {
                    ps.setString(1, question);
                    ps.setString(2, a);
                    ps.setString(3, b);
                    ps.setString(4, c);
                    ps.setString(5, d);
                    ps.setString(6, correct);
                    int rowsAffected = ps.executeUpdate();
                    
                    if (rowsAffected > 0) {
                        resp.sendRedirect(req.getContextPath() + "/Admin/AddQuestion?msg=added");
                    } else {
                        resp.sendRedirect(req.getContextPath() + "/Admin/AddQuestion?msg=error");
                    }
                }
            } catch (SQLException e) {
                e.printStackTrace();
                resp.sendRedirect(req.getContextPath() + "/Admin/AddQuestion?msg=error");
            }
        }
    }
    
    private String renderFuturisticForm(String contextPath) {
        return "<!DOCTYPE html>" +
               "<html lang='en'>" +
               "    <meta charset='UTF-8'>" +
               "    <meta name='viewport' content='width=device-width, initial-scale=1.0'>" +
               "    <title>Add Question - NeoQuiz Admin</title>" +
               "    <style>" +
               "        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Orbitron', sans-serif; }" +
               "        :root {" +
               "            --primary: #00f3ff; --secondary: #b967ff; --accent: #ff2e8b;" +
               "            --dark: #0a0a1a; --darker: #050510; --light: #e0f8ff;" +
               "            --card-bg: rgba(16, 18, 40, 0.7); --glow: 0 0 15px var(--primary);" +
               "        }" +
               "        body { background: linear-gradient(135deg, var(--darker) 0%, var(--dark) 100%); color: var(--light); min-height: 100vh; }" +
               "        .container { max-width: 800px; margin: 0 auto; padding: 30px; }" +
               "        .header { text-align: center; margin-bottom: 40px; padding: 20px; }" +
               "        .header h1 { font-size: 3rem; background: linear-gradient(90deg, var(--primary), var(--secondary)); -webkit-background-clip: text; color: transparent; }" +
               "        .form-card { background: var(--card-bg); border-radius: 15px; padding: 30px; border: 1px solid rgba(0, 243, 255, 0.2); }" +
               "        .form-group { margin-bottom: 25px; }" +
               "        .form-label { display: block; margin-bottom: 10px; color: var(--primary); }" +
               "        .form-input, .form-textarea { width: 100%; background: rgba(30, 35, 70, 0.5); border: 1px solid rgba(0, 243, 255, 0.3); border-radius: 10px; padding: 15px; color: var(--light); }" +
               "        .submit-btn { background: linear-gradient(135deg, var(--primary), var(--secondary)); color: var(--dark); border: none; padding: 15px 40px; border-radius: 50px; cursor: pointer; }" +
               "    </style>" +
               "    <link href='https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700&display=swap' rel='stylesheet'>" +
               "</head>" +
               "<body>" +
               "    <div class='container'>" +
               "        <div class='header'>" +
               "            <h1>ADD QUESTION</h1>" +
               "            <p>NeoQuiz Administration Panel</p>" +
               "        </div>" +
               "        <form method='post' class='form-card'>" +
               "            <div class='form-group'>" +
               "                <label class='form-label'>Question Text</label>" +
               "                <textarea name='question' class='form-textarea' rows='3' required></textarea>" +
               "            </div>" +
               "            <div class='form-group'>" +
               "                <label class='form-label'>Option A</label>" +
               "                <input type='text' name='a' class='form-input' required>" +
               "            </div>" +
               "            <div class='form-group'>" +
               "                <label class='form-label'>Option B</label>" +
               "                <input type='text' name='b' class='form-input' required>" +
               "            </div>" +
               "            <div class='form-group'>" +
               "                <label class='form-label'>Option C</label>" +
               "                <input type='text' name='c' class='form-input'>" +
               "            </div>" +
               "            <div class='form-group'>" +
               "                <label class='form-label'>Option D</label>" +
               "                <input type='text' name='d' class='form-input'>" +
               "            </div>" +
               "            <div class='form-group'>" +
               "                <label class='form-label'>Correct Answer (A/B/C/D)</label>" +
               "                <input type='text' name='correct' class='form-input' maxlength='1' required>" +
               "            </div>" +
               "            <button type='submit' class='submit-btn'>ADD QUESTION</button>" +
               "        </form>" +
               "    </div>" +
               "</body>" +
               "</html>";
    }
}