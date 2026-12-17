
package com.bookmanagement.controller;

import java.io.IOException;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.Base64;

import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bookmanagement.util.DBConnection;

@WebServlet("/auth")
public class AuthServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private static final int ITERATIONS = 120000;
    private static final int KEY_LENGTH = 256;

    // Handle registration and login
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if ("register".equals(action)) {
            registerUser(request, response);

        } else if ("login".equals(action)) {
            loginUser(request, response);

        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid action");
        }
    }

    // Handle logout
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("logout".equals(action)) {

            HttpSession session = request.getSession(false);

            if (session != null) {
                session.invalidate();
            }

            response.sendRedirect(
                request.getContextPath() + "/login.jsp");

        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid action");
        }
    }

    // User registration
    private void registerUser(HttpServletRequest request,
                              HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword =
                request.getParameter("confirmPassword");

        if (fullName == null || email == null ||
            password == null || confirmPassword == null ||
            fullName.trim().isEmpty() || email.trim().isEmpty() ||
            password.isEmpty() || confirmPassword.isEmpty()) {

            request.setAttribute("error",
                    "Please fill in all fields.");

            request.getRequestDispatcher("/register.jsp")
                   .forward(request, response);
            return;
        }

        fullName = fullName.trim();
        email = email.trim().toLowerCase();

        if (fullName.length() > 100 || email.length() > 100) {
            request.setAttribute("error",
                    "Name or email is too long.");

            request.getRequestDispatcher("/register.jsp")
                   .forward(request, response);
            return;
        }

        if (password.length() < 8) {
            request.setAttribute("error",
                    "Password must contain at least 8 characters.");

            request.getRequestDispatcher("/register.jsp")
                   .forward(request, response);
            return;
        }

        if (!password.equals(confirmPassword)) {
            request.setAttribute("error",
                    "Passwords do not match.");

            request.getRequestDispatcher("/register.jsp")
                   .forward(request, response);
            return;
        }

        String checkSql =
                "SELECT id FROM users WHERE email = ?";

        String insertSql =
                "INSERT INTO users "
                + "(full_name, email, password_hash, password_salt, role) "
                + "VALUES (?, ?, ?, ?, 'USER')";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new Exception("Database connection failed.");
            }

            // Check whether email already exists
            try (PreparedStatement check =
                    con.prepareStatement(checkSql)) {

                check.setString(1, email);

                try (ResultSet rs = check.executeQuery()) {

                    if (rs.next()) {
                        request.setAttribute("error",
                                "Email is already registered.");

                        request.getRequestDispatcher("/register.jsp")
                               .forward(request, response);
                        return;
                    }
                }
            }

            // Generate salt and hash password
            byte[] salt = generateSalt();

            String saltText =
                    Base64.getEncoder().encodeToString(salt);

            String hashedPassword =
                    hashPassword(password, salt);

            // Insert user into database
            try (PreparedStatement ps =
                    con.prepareStatement(insertSql)) {

                ps.setString(1, fullName);
                ps.setString(2, email);
                ps.setString(3, hashedPassword);
                ps.setString(4, saltText);

                int result = ps.executeUpdate();

                if (result > 0) {

                    HttpSession session = request.getSession();

                    session.setAttribute("authMessage",
                            "Registration successful! Please login.");

                    response.sendRedirect(
                            request.getContextPath() + "/login.jsp");

                } else {
                    request.setAttribute("error",
                            "Registration failed. Please try again.");

                    request.getRequestDispatcher("/register.jsp")
                           .forward(request, response);
                }
            }

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute("error",
                    "Registration failed. Please try again.");

            request.getRequestDispatcher("/register.jsp")
                   .forward(request, response);
        }
    }

    // User and Admin login
    private void loginUser(HttpServletRequest request,
                           HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null ||
            email.trim().isEmpty() || password.isEmpty()) {

            request.setAttribute("error",
                    "Please enter email and password.");

            request.getRequestDispatcher("/login.jsp")
                   .forward(request, response);
            return;
        }

        email = email.trim().toLowerCase();

        String sql =
                "SELECT id, full_name, email, password_hash, "
                + "password_salt, role FROM users WHERE email = ?";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new Exception("Database connection failed.");
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, email);

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {

                        String storedHash =
                                rs.getString("password_hash");

                        String storedSalt =
                                rs.getString("password_salt");

                        byte[] salt =
                                Base64.getDecoder().decode(storedSalt);

                        String enteredHash =
                                hashPassword(password, salt);

                        // Compare entered and stored password hashes
                        boolean passwordMatches =
                                MessageDigest.isEqual(
                                    enteredHash.getBytes(
                                        java.nio.charset.StandardCharsets.UTF_8),
                                    storedHash.getBytes(
                                        java.nio.charset.StandardCharsets.UTF_8)
                                );

                        if (passwordMatches) {

                            String role = rs.getString("role");

                            // Only ADMIN and USER roles are accepted
                            if (!"ADMIN".equalsIgnoreCase(role) &&
                                !"USER".equalsIgnoreCase(role)) {

                                request.setAttribute("error",
                                        "Your account role is invalid.");

                                request.getRequestDispatcher("/login.jsp")
                                       .forward(request, response);
                                return;
                            }

                            // Create a new session after login
                            HttpSession oldSession =
                                    request.getSession(false);

                            if (oldSession != null) {
                                oldSession.invalidate();
                            }

                            HttpSession session =
                                    request.getSession(true);

                            session.setAttribute("loggedIn", true);
                            session.setAttribute("userId",
                                    rs.getInt("id"));
                            session.setAttribute("userName",
                                    rs.getString("full_name"));
                            session.setAttribute("userEmail",
                                    rs.getString("email"));
                            session.setAttribute("userRole", role);

                            session.setMaxInactiveInterval(30 * 60);

                            // Redirect according to role
                            if ("ADMIN".equalsIgnoreCase(role)) {

                                response.sendRedirect(
                                    request.getContextPath()
                                    + "/dashboard");

                            } else {

                                response.sendRedirect(
                                    request.getContextPath()
                                    + "/userDashboard.jsp");
                            }

                        } else {

                            request.setAttribute("error",
                                    "Invalid email or password.");

                            request.getRequestDispatcher("/login.jsp")
                                   .forward(request, response);
                        }

                    } else {

                        request.setAttribute("error",
                                "Invalid email or password.");

                        request.getRequestDispatcher("/login.jsp")
                               .forward(request, response);
                    }
                }
            }

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute("error",
                    "Login failed. Please try again.");

            request.getRequestDispatcher("/login.jsp")
                   .forward(request, response);
        }
    }

    // Generate random salt
    private byte[] generateSalt() {

        byte[] salt = new byte[16];

        SecureRandom random = new SecureRandom();
        random.nextBytes(salt);

        return salt;
    }

    // Hash password using PBKDF2
    private String hashPassword(String password, byte[] salt)
            throws Exception {

        PBEKeySpec spec = new PBEKeySpec(
                password.toCharArray(),
                salt,
                ITERATIONS,
                KEY_LENGTH
        );

        try {
            SecretKeyFactory factory =
                    SecretKeyFactory.getInstance(
                            "PBKDF2WithHmacSHA256");

            byte[] hash = factory.generateSecret(spec).getEncoded();

            return Base64.getEncoder().encodeToString(hash);

        } finally {
            spec.clearPassword();
        }
    }
}
