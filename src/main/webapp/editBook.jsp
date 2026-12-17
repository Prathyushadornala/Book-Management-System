
<%@ page import="com.bookmanagement.model.Book" %>
<%@ page import="javax.servlet.http.HttpServletResponse" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // Check login
    if (!Boolean.TRUE.equals(session.getAttribute("loggedIn"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    // Only ADMIN can access this page
    String role = (String) session.getAttribute("userRole");

    if (!"ADMIN".equalsIgnoreCase(role)) {
        response.sendError(
            HttpServletResponse.SC_FORBIDDEN,
            "Access denied. Only Admin can edit books."
        );
        return;
    }

    // Get book details
    Book book = (Book) request.getAttribute("book");

    if (book == null) {
        response.sendRedirect(
            request.getContextPath() + "/BookServlet?action=list");
        return;
    }

    String message = (String) session.getAttribute("message");
    String messageType = (String) session.getAttribute("messageType");

    session.removeAttribute("message");
    session.removeAttribute("messageType");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Edit Book | BookSpace</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
}

body {
    background: #f5f2e9;
    color: #263c32;
}

/* Navbar */

.navbar {
    background: #183d32;
    color: white;
    padding: 18px 6%;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo {
    font-size: 23px;
    font-weight: bold;
}

.logo span {
    color: #d7b66b;
}

.nav-links {
    display: flex;
    gap: 25px;
}

.nav-links a {
    color: white;
    text-decoration: none;
    font-size: 14px;
    font-weight: 600;
}

.nav-links a:hover {
    color: #e6c77d;
}

/* Container */

.container {
    max-width: 750px;
    margin: 45px auto;
    padding: 0 20px;
}

.heading {
    margin-bottom: 25px;
}

.heading h1 {
    color: #183d32;
    font-size: 30px;
    margin-bottom: 8px;
}

.heading p {
    color: #778078;
    font-size: 14px;
}

/* Form Card */

.form-card {
    background: white;
    padding: 35px;
    border-radius: 16px;
    border: 1px solid #e9e4d7;
    box-shadow: 0 8px 25px rgba(0,0,0,0.05);
}

.form-card h2 {
    color: #183d32;
    font-size: 21px;
    margin-bottom: 8px;
}

.form-description {
    color: #849087;
    font-size: 13px;
    margin-bottom: 28px;
}

.form-group {
    margin-bottom: 20px;
}

label {
    display: block;
    font-size: 14px;
    font-weight: 600;
    margin-bottom: 8px;
    color: #315849;
}

input, select {
    width: 100%;
    padding: 13px 14px;
    border: 1px solid #dcded6;
    border-radius: 8px;
    font-size: 14px;
    outline: none;
    background: #fdfdfb;
    color: #263c32;
}

input:focus, select:focus {
    border-color: #315849;
    box-shadow: 0 0 0 3px rgba(49,88,73,0.10);
}

.form-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 18px;
}

/* Buttons */

.buttons {
    display: flex;
    gap: 12px;
    margin-top: 28px;
}

button, .cancel-btn {
    padding: 13px 23px;
    border: none;
    border-radius: 8px;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
    text-decoration: none;
    transition: 0.3s;
}

button {
    background: #183d32;
    color: white;
}

button:hover {
    background: #d0a94f;
    color: #183d32;
}

.cancel-btn {
    background: #eee8d8;
    color: #315849;
}

.cancel-btn:hover {
    background: #e1dac8;
}

/* Alerts */

.alert {
    padding: 13px 16px;
    margin-bottom: 20px;
    border-radius: 8px;
    font-size: 14px;
}

.alert.success {
    background: #e3f3e7;
    color: #24623b;
}

.alert.error {
    background: #fbe8e6;
    color: #a33129;
}

/* Footer */

.footer {
    text-align: center;
    padding: 22px;
    color: #849087;
    font-size: 13px;
}

/* Responsive */

@media(max-width: 600px) {

    .navbar {
        flex-direction: column;
        gap: 15px;
    }

    .nav-links {
        gap: 15px;
    }

    .form-card {
        padding: 22px;
    }

    .form-row {
        grid-template-columns: 1fr;
        gap: 0;
    }

    .heading h1 {
        font-size: 25px;
    }
}

</style>

</head>

<body>

<nav class="navbar">

    <div class="logo">Book<span>Space</span></div>

    <div class="nav-links">

        <a href="<%= request.getContextPath() %>/dashboard">
            Dashboard
        </a>

        <a href="<%= request.getContextPath() %>/addBook.jsp">
            Add Book
        </a>

        <a href="<%= request.getContextPath() %>/BookServlet?action=list">
            View Books
        </a>

        <a href="<%= request.getContextPath() %>/auth?action=logout">
            Logout
        </a>

    </div>

</nav>

<div class="container">

    <div class="heading">

        <h1>Edit Book Details</h1>

        <p>
            Update your book information and keep your collection organized.
        </p>

    </div>

    <div class="form-card">

        <h2>Update Book Information</h2>

        <p class="form-description">
            Modify the details below and save your changes.
        </p>

        <% if (message != null) { %>

            <div class="alert <%= "success".equals(messageType) ? "success" : "error" %>">
                <%= message %>
            </div>

        <% } %>

        <form action="<%= request.getContextPath() %>/BookServlet"
              method="post">

            <input type="hidden" name="action" value="update">

            <input type="hidden" name="id"
                   value="<%= book.getId() %>">

            <div class="form-group">

                <label for="bookName">Book Name</label>

                <input type="text"
                       id="bookName"
                       name="bookName"
                       value="<%= book.getBookName() %>"
                       minlength="2"
                       maxlength="100"
                       required>

            </div>

            <div class="form-group">

                <label for="author">Author Name</label>

                <input type="text"
                       id="author"
                       name="author"
                       value="<%= book.getAuthor() %>"
                       minlength="2"
                       maxlength="100"
                       required>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <label for="price">Price (₹)</label>

                    <input type="number"
                           id="price"
                           name="price"
                           value="<%= book.getPrice() %>"
                           min="0.01"
                           max="99999999.99"
                           step="0.01"
                           required>

                </div>

                <div class="form-group">

                    <label for="category">Category</label>

                    <select id="category" name="category" required>

                        <option value="Programming"
                            <%= "Programming".equals(book.getCategory()) ? "selected" : "" %>>
                            Programming
                        </option>

                        <option value="Science"
                            <%= "Science".equals(book.getCategory()) ? "selected" : "" %>>
                            Science
                        </option>

                        <option value="Biography"
                            <%= "Biography".equals(book.getCategory()) ? "selected" : "" %>>
                            Biography
                        </option>

                        <option value="Fiction"
                            <%= "Fiction".equals(book.getCategory()) ? "selected" : "" %>>
                            Fiction
                        </option>

                        <option value="History"
                            <%= "History".equals(book.getCategory()) ? "selected" : "" %>>
                            History
                        </option>

                        <option value="Other"
                            <%= "Other".equals(book.getCategory()) ? "selected" : "" %>>
                            Other
                        </option>

                    </select>

                </div>

            </div>

            <div class="form-group">

                <label for="availability">Availability</label>

                <select id="availability"
                        name="availability"
                        required>

                    <option value="Available"
                        <%= "Available".equals(book.getAvailability()) ? "selected" : "" %>>
                        Available
                    </option>

                    <option value="Unavailable"
                        <%= "Unavailable".equals(book.getAvailability()) ? "selected" : "" %>>
                        Unavailable
                    </option>

                </select>

            </div>

            <div class="buttons">

                <button type="submit">
                    Save Changes
                </button>

                <a class="cancel-btn"
                   href="<%= request.getContextPath() %>/BookServlet?action=list">
                    Cancel
                </a>

            </div>

        </form>

    </div>

</div>

<footer class="footer">
    © 2026 BookSpace | Library Management System
</footer>

</body>
</html>
