```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpServletResponse" %>

<%
    if (!Boolean.TRUE.equals(session.getAttribute("loggedIn"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String role = (String) session.getAttribute("userRole");

    if (!"ADMIN".equalsIgnoreCase(role)) {
        response.sendError(HttpServletResponse.SC_FORBIDDEN,
                "Access denied. Admin only.");
        return;
    }

    String userName = (String) session.getAttribute("userName");

    Object total = request.getAttribute("totalBooks");
    Object available = request.getAttribute("availableBooks");
    Object unavailable = request.getAttribute("unavailableBooks");

    if (total == null) total = 0;
    if (available == null) available = 0;
    if (unavailable == null) unavailable = 0;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>BookSpace | Admin Dashboard</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #f5f2e9;
    color: #263b30;
}

.container {
    display: flex;
    min-height: 100vh;
}

/* Sidebar */
.sidebar {
    width: 245px;
    background: #183d30;
    color: white;
    padding: 35px 22px;
    flex-shrink: 0;
}

.logo {
    font-size: 27px;
    font-weight: bold;
    margin-bottom: 55px;
}

.sidebar h3 {
    font-size: 13px;
    color: #c6d5ca;
    margin-bottom: 18px;
    text-transform: uppercase;
}

.sidebar a {
    display: block;
    color: white;
    text-decoration: none;
    padding: 14px;
    margin-bottom: 10px;
    border-radius: 7px;
    font-size: 15px;
}

.sidebar a:hover,
.sidebar a.active {
    background: #315b47;
}

/* Main section */
.main {
    flex: 1;
    padding: 35px 45px;
    min-width: 0;
}

.topbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 45px;
}

.topbar h2 {
    font-size: 25px;
}

.logout {
    text-decoration: none;
    color: white;
    background: #b18a45;
    padding: 12px 23px;
    border-radius: 6px;
}

.logout:hover {
    background: #967238;
}

/* Welcome */
.welcome {
    margin-bottom: 35px;
}

.welcome h1 {
    font-size: 32px;
    margin-bottom: 12px;
    color: #183d30;
}

.welcome p {
    color: #68756d;
    font-size: 16px;
}

.section-title {
    font-size: 22px;
    margin-bottom: 20px;
}

/* Statistics cards */
.stats {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
    gap: 22px;
    margin-bottom: 40px;
}

.stat-card {
    background: white;
    padding: 27px;
    border-radius: 12px;
    border-left: 5px solid #b18a45;
    box-shadow: 0 4px 15px rgba(0,0,0,0.05);
    transition: transform 0.2s ease;
}

.stat-card:hover {
    transform: translateY(-4px);
}

.stat-card h3 {
    font-size: 15px;
    color: #68756d;
    margin-bottom: 18px;
}

.stat-card h1 {
    font-size: 35px;
    color: #183d30;
}

/* Action cards */
.actions {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 22px;
    margin-bottom: 35px;
}

.action-card {
    background: white;
    padding: 28px;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.05);
}

.action-card h3 {
    margin-bottom: 12px;
    color: #183d30;
}

.action-card p {
    color: #68756d;
    line-height: 1.6;
    margin-bottom: 20px;
}

.action-card a {
    display: inline-block;
    background: #183d30;
    color: white;
    padding: 11px 20px;
    border-radius: 6px;
    text-decoration: none;
}

.action-card a:hover {
    background: #315b47;
}

/* Tip */
.tip {
    background: #e8e1cf;
    padding: 22px;
    border-radius: 10px;
    line-height: 1.6;
}

.tip h3 {
    margin-bottom: 8px;
}

/* Error */
.error {
    color: #a52b2b;
    margin-bottom: 15px;
}

/* Footer */
.footer {
    text-align: center;
    margin-top: 45px;
    color: #788078;
    font-size: 13px;
}

/* Responsive design */
@media(max-width: 850px) {
    .container {
        flex-direction: column;
    }

    .sidebar {
        width: 100%;
        padding: 25px;
    }

    .logo {
        margin-bottom: 25px;
    }

    .main {
        padding: 25px;
    }

    .actions {
        grid-template-columns: 1fr;
    }
}
</style>
</head>

<body>

<div class="container">

    <!-- Sidebar -->
    <aside class="sidebar">

        <div class="logo">BookSpace</div>

        <h3>Menu</h3>

        <a href="<%=request.getContextPath()%>/dashboard"
           class="active">
            Dashboard
        </a>

        <a href="<%=request.getContextPath()%>/addBook.jsp">
            Add Book
        </a>

        <a href="<%=request.getContextPath()%>/BookServlet?action=list">
            View Books
        </a>

        <a href="<%=request.getContextPath()%>/auth?action=logout">
            Logout
        </a>

    </aside>

    <!-- Main Dashboard -->
    <main class="main">

        <div class="topbar">

            <h2>Admin Dashboard</h2>

            <a class="logout"
               href="<%=request.getContextPath()%>/auth?action=logout">
                Logout
            </a>

        </div>

        <!-- Welcome section -->
        <section class="welcome">

            <h1>
                Welcome, <%= userName == null ? "Admin" : userName %>!
            </h1>

            <p>Manage your books easily from one place.</p>

        </section>

        <% if (request.getAttribute("dashboardError") != null) { %>

            <p class="error">
                <%= request.getAttribute("dashboardError") %>
            </p>

        <% } %>

        <!-- Statistics -->
        <h2 class="section-title">Your Book Overview</h2>

        <div class="stats">

            <div class="stat-card">
                <h3>Total Books</h3>
                <h1><%= total %></h1>
            </div>

            <div class="stat-card">
                <h3>Available Books</h3>
                <h1><%= available %></h1>
            </div>

            <div class="stat-card">
                <h3>Unavailable Books</h3>
                <h1><%= unavailable %></h1>
            </div>

        </div>

        <!-- Management section -->
        <h2 class="section-title">Manage Your Books</h2>

        <div class="actions">

            <div class="action-card">

                <h3>Add New Book</h3>

                <p>
                    Add new books with their name, author,
                    price, category and availability.
                </p>

                <a href="<%=request.getContextPath()%>/addBook.jsp">
                    Add Book
                </a>

            </div>

            <div class="action-card">

                <h3>Explore Your Books</h3>

                <p>
                    View your saved books, search records,
                    update details and delete books.
                </p>

                <a href="<%=request.getContextPath()%>/BookServlet?action=list">
                    View Books
                </a>

            </div>

        </div>

        <!-- Tip -->
        <div class="tip">

            <h3>Book Management Tip</h3>

            <p>
                Keep your book details updated to maintain
                accurate records of available and unavailable books.
            </p>

        </div>

        <!-- Footer -->
        <div class="footer">
            BookSpace. Your Books, Organized.
        </div>

    </main>

</div>

</body>
</html>
```