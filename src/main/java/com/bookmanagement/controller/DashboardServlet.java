
package com.bookmanagement.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bookmanagement.dao.BookDAO;
import com.bookmanagement.listener.SessionTrackerListener;
import com.bookmanagement.util.DBConnection;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private BookDAO bookDAO;

    @Override
    public void init() throws ServletException {
        bookDAO = new BookDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Check whether the user is logged in as ADMIN
        if (session == null ||
            !Boolean.TRUE.equals(session.getAttribute("loggedIn"))) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        String role = (String) session.getAttribute("userRole");

        if (!"ADMIN".equalsIgnoreCase(role)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN,
                    "Access denied. Admin only.");
            return;
        }

        try {

            // Book statistics
            int totalBooks = bookDAO.getTotalBooks();
            int availableBooks = bookDAO.getAvailableBooks();
            int unavailableBooks = bookDAO.getUnavailableBooks();

            // Registered user count
            int totalUsers = 0;

            String sql =
                    "SELECT COUNT(*) FROM users WHERE role = 'USER'";

            try (Connection con = DBConnection.getConnection()) {

                if (con == null) {
                    throw new Exception("Database connection failed.");
                }

                try (PreparedStatement ps =
                        con.prepareStatement(sql);
                     ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {
                        totalUsers = rs.getInt(1);
                    }
                }
            }

            // Currently logged-in unique users
            int onlineUsers =
                    SessionTrackerListener.getOnlineUserCount();

            // Send statistics to JSP
            request.setAttribute("totalBooks", totalBooks);
            request.setAttribute("availableBooks", availableBooks);
            request.setAttribute("unavailableBooks", unavailableBooks);

            request.setAttribute("totalUsers", totalUsers);
            request.setAttribute("onlineUsers", onlineUsers);

            System.out.println("DashboardServlet is running");
            System.out.println("Total Books: " + totalBooks);
            System.out.println("Available Books: " + availableBooks);
            System.out.println("Unavailable Books: " + unavailableBooks);
            System.out.println("Registered Users: " + totalUsers);
            System.out.println("Online Users: " + onlineUsers);

            request.getRequestDispatcher("/index.jsp")
                   .forward(request, response);

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute("dashboardError",
                    "Unable to load dashboard statistics.");

            request.getRequestDispatcher("/index.jsp")
                   .forward(request, response);
        }
    }
}
