
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (Boolean.TRUE.equals(session.getAttribute("loggedIn"))) {

        String role = (String) session.getAttribute("userRole");

        if ("ADMIN".equalsIgnoreCase(role)) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
        } else {
            response.sendRedirect(request.getContextPath() + "/userDashboard.jsp");
        }

        return;
    }

    String error = (String) request.getAttribute("error");
    String message = (String) session.getAttribute("authMessage");

    session.removeAttribute("authMessage");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>BookSpace | Register</title>

<style>

* {
    box-sizing: border-box;
    font-family: 'Segoe UI', Arial, sans-serif;
}

body {
    margin: 0;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: #f5f2e9;
    padding: 20px;
}

.card {
    background: white;
    width: 100%;
    max-width: 430px;
    padding: 38px;
    border-radius: 16px;
    box-shadow: 0 8px 30px rgba(0,0,0,.08);
}

.logo {
    text-align: center;
    color: #183d32;
    font-size: 28px;
    font-weight: bold;
}

.logo span {
    color: #c9a34d;
}

h2 {
    text-align: center;
    color: #183d32;
    margin: 12px 0 8px;
}

.subtitle {
    text-align: center;
    color: #78847d;
    margin-bottom: 25px;
}

label {
    display: block;
    margin: 15px 0 7px;
    color: #315344;
    font-weight: 600;
}

input {
    width: 100%;
    padding: 12px;
    border: 1px solid #d9ded8;
    border-radius: 7px;
    font-size: 15px;
}

input:focus {
    outline: 2px solid #c9a34d;
    border-color: transparent;
}

button {
    width: 100%;
    margin-top: 24px;
    padding: 13px;
    background: #183d32;
    color: white;
    border: 0;
    border-radius: 7px;
    font-size: 16px;
    cursor: pointer;
}

button:hover {
    background: #2c5a49;
}

.message {
    color: #246b38;
    background: #e8f5eb;
    padding: 10px;
    border-radius: 6px;
    text-align: center;
    margin-bottom: 12px;
}

.error {
    color: #a33;
    background: #fdeaea;
    padding: 10px;
    border-radius: 6px;
    text-align: center;
    margin-bottom: 12px;
}

.bottom {
    text-align: center;
    margin-top: 20px;
    color: #78847d;
}

a {
    color: #183d32;
    font-weight: 600;
    text-decoration: none;
}

a:hover {
    color: #c9a34d;
}

</style>
</head>

<body>

<div class="card">

    <div class="logo">Book<span>Space.</span></div>

    <h2>Create Account</h2>

    <p class="subtitle">Register to explore our books.</p>

    <% if (message != null) { %>
        <p class="message"><%= message %></p>
    <% } %>

    <% if (error != null) { %>
        <p class="error"><%= error %></p>
    <% } %>

    <form action="<%= request.getContextPath() %>/auth"
          method="post">

        <input type="hidden" name="action" value="register">

        <label>Full Name</label>
        <input type="text"
               name="fullName"
               required
               minlength="2"
               maxlength="100"
               placeholder="Enter your full name">

        <label>Email Address</label>
        <input type="email"
               name="email"
               required
               maxlength="100"
               placeholder="Enter your email">

        <label>Password</label>
        <input type="password"
               name="password"
               required
               minlength="8"
               placeholder="At least 8 characters">

        <label>Confirm Password</label>
        <input type="password"
               name="confirmPassword"
               required
               minlength="8"
               placeholder="Confirm your password">

        <button type="submit">Register</button>

    </form>

    <p class="bottom">
        Already have an account?
        <a href="<%= request.getContextPath() %>/login.jsp">
            Login
        </a>
    </p>

</div>

</body>
</html>
