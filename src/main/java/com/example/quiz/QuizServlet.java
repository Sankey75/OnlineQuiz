package com.example.quiz;

import com.example.quiz.DBUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/Quiz")
public class QuizServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("user_id") == null) {
            resp.sendRedirect("Login.jsp");
            return;
        }

        List<Question> questions = new ArrayList<>();
        try (Connection con = DBUtil.getConnection()) {
            String sql = "SELECT * FROM questions";
            try (PreparedStatement ps = con.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Question q = new Question(
                        rs.getInt("id"),
                        rs.getString("question_text"),
                        rs.getString("option_a"),
                        rs.getString("option_b"),
                        rs.getString("option_c"),
                        rs.getString("option_d"),
                        rs.getString("correct_option")
                    );
                    questions.add(q);
                }
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }

        req.setAttribute("questions", questions);
        req.getRequestDispatcher("Quiz.jsp").forward(req, resp);
    }

    // simple inner class to hold question - can be top-level in model package
    public static class Question {
        public int id;
        public String question, a, b, c, d, correct;
        public Question(int id, String question, String a, String b, String c, String d, String correct){
            this.id = id; this.question = question; this.a = a; this.b = b; this.c = c; this.d = d; this.correct = correct;
        }
    }
}
