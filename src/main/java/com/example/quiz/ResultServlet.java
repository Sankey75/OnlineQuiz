package com.example.quiz;

import java.io.IOException;
import java.sql.*;
import java.util.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/results")
public class ResultServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("userId") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }
        int userId = (int) s.getAttribute("userId");
        List<Map<String,Object>> list = new ArrayList<>();
        try (Connection con = DBUtil.getConnection()) {
            String sql = "SELECT score, total, taken_at FROM results WHERE user_id=? ORDER BY taken_at DESC";
            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setInt(1, userId);
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        Map<String,Object> row = new HashMap<>();
                        row.put("score", rs.getInt("score"));
                        row.put("total", rs.getInt("total"));
                        row.put("taken_at", rs.getTimestamp("taken_at"));
                        list.add(row);
                    }
                }
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
        req.setAttribute("results", list);
        req.getRequestDispatcher("result.jsp").forward(req, resp);
    }
}
