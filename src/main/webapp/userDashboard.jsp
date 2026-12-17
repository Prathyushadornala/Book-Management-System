
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (!Boolean.TRUE.equals(session.getAttribute("loggedIn"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String role = (String) session.getAttribute("userRole");

    if (!"USER".equalsIgnoreCase(role)) {
        if ("ADMIN".equalsIgnoreCase(role)) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
        } else {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
        }
        return;
    }

    String userName = (String) session.getAttribute("userName");

    if (userName == null) {
        userName = "Reader";
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>BookSpace | User Dashboard</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: Arial, sans-serif;
}

body {
    background: #f5f3e9;
    color: #333;
}

.navbar {
    background: #244b3c;
    color: white;
    padding: 20px 7%;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo {
    font-size: 25px;
    font-weight: bold;
    letter-spacing: 1px;
}

.navbar a {
    color: white;
    text-decoration: none;
    margin-left: 25px;
    font-size: 14px;
}

.navbar a:hover {
    color: #e5c27a;
}

.container {
    width: 85%;
    max-width: 1100px;
    margin: 50px auto;
}

.welcome {
    background: #244b3c;
    color: white;
    padding: 45px;
    border-radius: 14px;
    margin-bottom: 35px;
}

.welcome h1 {
    font-size: 32px;
    margin-bottom: 12px;
}

.welcome p {
    color: #e4e9e4;
    line-height: 1.7;
}

.section-title {
    color: #244b3c;
    margin-bottom: 20px;
    font-size: 23px;
}

.cards {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
    gap: 22px;
}

.card {
    background: white;
    padding: 28px;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.07);
}

.card h2 {
    color: #244b3c;
    margin-bottom: 12px;
    font-size: 21px;
}

.card p {
    color: #666;
    line-height: 1.7;
    margin-bottom: 22px;
}

.btn {
    display: inline-block;
    background: #244b3c;
    color: white;
    text-decoration: none;
    padding: 12px 22px;
    border-radius: 6px;
    transition: 0.3s;
}

.btn:hover {
    background: #18382c;
}

.footer {
    text-align: center;
    padding: 25px;
    color: #777;
    margin-top: 50px;
}

@media(max-width: 600px) {
    .navbar {
        padding: 18px 5%;
        flex-direction: column;
        gap: 18px;
    }

    .navbar a {
        margin: 0 10px;
    }

    .container {
        width: 90%;
        margin: 30px auto;
    }

    .welcome {
        padding: 30px 22px;
    }

    .welcome h1 {
        font-size: 25px;
    }
}
</style>
</head>

<body>

<div class="navbar">

    <div class="logo">BookSpace</div>

    <div>
        <a href="<%= request.getContextPath() %>/BookServlet?action=list">
            Browse Books
        </a>

        <a href="<%= request.getContextPath() %>/auth?action=logout">
            Logout
        </a>
    </div>

</div>

<div class="container">

    <div class="welcome">
        <h1>Welcome, <%= userName %>!</h1>

        <p>
            Your personal reading space.
            Explore books, discover new authors and find your next favourite read.
        </p>
    </div>

    <h2 class="section-title">Explore BookSpace</h2>

    <div class="cards">

        <div class="card">
            <h2>Browse Books</h2>

            <p>
                Explore our complete book collection and discover books
                from different categories.
            </p>

            <a class="btn"
               href="<%= request.getContextPath() %>/BookServlet?action=list">
                View Books
            </a>
        </div>

        <div class="card">
            <h2>Find Your Book</h2>

            <p>
                Search for books using their name, author or category
                and find what you want to read.
            </p>

            <a class="btn"
               href="<%= request.getContextPath() %>/BookServlet?action=list">
                Search Books
            </a>
        </div>

    </div>

</div>

<div class="footer">
    <p>BookSpace | Your Reading Journey Starts Here</p>
</div>

</body>
</html>
