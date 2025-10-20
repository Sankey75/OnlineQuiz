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
import java.util.*;

@WebServlet("/submitQuiz")
public class SubmitQuizServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("userId") == null) {
            resp.sendRedirect("Login.jsp");
            return;
        }
        int userId = (int) s.getAttribute("userId");

        Map<Integer, String[]> qCorrectMap = new HashMap<>(); // id -> [correctOption]
        List<Integer> qIds = new ArrayList<>();

        try (Connection con = DBUtil.getConnection()) {
            String sql = "SELECT id, correct_option FROM questions";
            try (PreparedStatement ps = con.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    int id = rs.getInt("id");
                    String correct = rs.getString("correct_option");
                    qCorrectMap.put(id, new String[]{correct});
                    qIds.add(id);
                }
            }

            int total = qIds.size();
            int score = 0;

            for (int qid : qIds) {
                String param = req.getParameter("q_" + qid);
                if (param != null) {
                    String correct = qCorrectMap.get(qid)[0];
                    if (param.equalsIgnoreCase(correct)) score++;
                }
            }

            String insert = "INSERT INTO results (user_id, score, total) VALUES (?,?,?)";
            try (PreparedStatement ps2 = con.prepareStatement(insert)) {
                ps2.setInt(1, userId);
                ps2.setInt(2, score);
                ps2.setInt(3, total);
                ps2.executeUpdate();
            }

            req.setAttribute("score", score);
            req.setAttribute("total", total);
            req.getRequestDispatcher("Result.jsp").forward(req, resp);

        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
