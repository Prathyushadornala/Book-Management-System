
<%@ page import="java.util.List" %>
<%@ page import="com.bookmanagement.model.Book" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    List<Book> books = (List<Book>) request.getAttribute("books");

    String message = (String) session.getAttribute("message");
    String messageType = (String) session.getAttribute("messageType");

    session.removeAttribute("message");
    session.removeAttribute("messageType");

    String keyword = request.getParameter("keyword");
    if (keyword == null) {
        keyword = "";
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Book Collection | BookSpace</title>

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

/* Main Container */
.container {
    max-width: 1250px;
    margin: 40px auto;
    padding: 0 25px;
}

/* Heading */
.heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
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

/* Add Button */
.add-btn {
    background: #183d32;
    color: white;
    text-decoration: none;
    padding: 12px 20px;
    border-radius: 8px;
    font-size: 14px;
    font-weight: 600;
    white-space: nowrap;
    transition: 0.3s;
}

.add-btn:hover {
    background: #d0a94f;
    color: #183d32;
}

/* Alert */
.alert {
    padding: 14px 18px;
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

/* Search */
.search-card {
    background: white;
    padding: 22px;
    border-radius: 13px;
    margin-bottom: 25px;
    border: 1px solid #e9e4d7;
    box-shadow: 0 4px 15px rgba(0,0,0,0.04);
}

.search-card h3 {
    color: #183d32;
    margin-bottom: 15px;
    font-size: 17px;
}

.search-form {
    display: flex;
    gap: 12px;
}

.search-form input {
    flex: 1;
    min-width: 0;
    padding: 13px 15px;
    border: 1px solid #dcded6;
    border-radius: 8px;
    outline: none;
    font-size: 14px;
}

.search-form input:focus {
    border-color: #315849;
    box-shadow: 0 0 0 3px rgba(49,88,73,0.10);
}

.search-btn, .reset-btn {
    padding: 12px 20px;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    text-decoration: none;
    font-weight: 600;
    font-size: 14px;
    transition: 0.3s;
}

.search-btn {
    background: #183d32;
    color: white;
}

.search-btn:hover {
    background: #315849;
}

.reset-btn {
    background: #eee8d8;
    color: #315849;
}

.reset-btn:hover {
    background: #e1dac8;
}

/* Table */
.table-card {
    background: white;
    border-radius: 14px;
    overflow: hidden;
    border: 1px solid #e9e4d7;
    box-shadow: 0 5px 18px rgba(0,0,0,0.04);
}

.table-heading {
    padding: 23px 25px;
    border-bottom: 1px solid #eeeae0;
}

.table-heading h2 {
    color: #183d32;
    font-size: 20px;
}

.table-heading p {
    color: #849087;
    font-size: 13px;
    margin-top: 6px;
}

.table-responsive {
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 750px;
}

thead {
    background: #edf1e9;
}

th {
    padding: 16px;
    text-align: left;
    color: #315849;
    font-size: 13px;
    text-transform: uppercase;
    letter-spacing: 0.5px;
}

td {
    padding: 17px 16px;
    border-bottom: 1px solid #f0eee8;
    font-size: 14px;
    color: #526357;
}

tbody tr:hover {
    background: #faf9f4;
}

.book-name {
    color: #183d32;
    font-weight: 700;
}

/* Status */
.status {
    display: inline-block;
    padding: 6px 11px;
    border-radius: 20px;
    font-size: 12px;
    font-weight: 600;
}

.available {
    background: #e3f3e7;
    color: #24623b;
}

.unavailable {
    background: #fbe8e6;
    color: #a33129;
}

/* Action Buttons */
.actions {
    display: flex;
    gap: 8px;
}

.edit-btn, .delete-btn {
    padding: 7px 12px;
    border-radius: 6px;
    text-decoration: none;
    border: none;
    font-size: 12px;
    font-weight: 600;
    cursor: pointer;
}

.edit-btn {
    background: #eee8d8;
    color: #315849;
}

.edit-btn:hover {
    background: #e1dac8;
}

.delete-btn {
    background: #fbe8e6;
    color: #a33129;
}

.delete-btn:hover {
    background: #f5d2ce;
}

.delete-form {
    display: inline;
}

/* Empty State */
.empty {
    text-align: center;
    padding: 45px 20px;
    color: #849087;
}

.empty-icon {
    font-size: 45px;
    margin-bottom: 12px;
}

.empty h3 {
    color: #183d32;
    margin-bottom: 8px;
}

/* Footer */
.footer {
    text-align: center;
    padding: 25px;
    color: #849087;
    font-size: 13px;
}

/* Responsive */
@media(max-width: 650px) {
    .navbar {
        flex-direction: column;
        gap: 15px;
    }

    .nav-links {
        gap: 15px;
    }

    .heading {
        flex-direction: column;
        align-items: flex-start;
    }

    .heading h1 {
        font-size: 25px;
    }

    .search-form {
        flex-wrap: wrap;
    }

    .search-form input {
        flex-basis: 100%;
    }
}
</style>
</head>

<body>

<nav class="navbar">
    <div class="logo">📚 Book<span>Space</span></div>

    <div class="nav-links">
        <a href="<%= request.getContextPath() %>/index.jsp">Home</a>
        <a href="<%= request.getContextPath() %>/addBook.jsp">Add Book</a>
        <a href="<%= request.getContextPath() %>/BookServlet?action=list">View Books</a>
    </div>
</nav>

<div class="container">

    <div class="heading">
        <div>
            <h1>My Book Collection 📖</h1>
            <p>Explore, search and manage all your library records.</p>
        </div>

        <a class="add-btn"
           href="<%= request.getContextPath() %>/addBook.jsp">
            + Add New Book
        </a>
    </div>

    <% if (message != null) { %>
        <div class="alert <%= "success".equals(messageType) ? "success" : "error" %>">
            <%= message %>
        </div>
    <% } %>

    <!-- Search -->
    <div class="search-card">

        <h3>🔍 Find a Book</h3>

        <form class="search-form"
              action="<%= request.getContextPath() %>/BookServlet"
              method="get">

            <input type="hidden" name="action" value="search">

            <input type="text"
                   name="keyword"
                   placeholder="Search by book name or author..."
                   value="<%= keyword %>">

            <button type="submit" class="search-btn">Search</button>

            <a class="reset-btn"
               href="<%= request.getContextPath() %>/BookServlet?action=list">
                View All
            </a>

        </form>

    </div>

    <!-- Books Table -->
    <div class="table-card">

        <div class="table-heading">
            <h2>Library Records</h2>
            <p>Your complete collection in one place.</p>
        </div>

        <div class="table-responsive">

            <table>

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Book Name</th>
                        <th>Author</th>
                        <th>Price</th>
                        <th>Category</th>
                        <th>Availability</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>

                <% if (books != null && !books.isEmpty()) {
                       for (Book book : books) { %>

                    <tr>
                        <td><%= book.getId() %></td>

                        <td class="book-name">
                            <%= book.getBookName() %>
                        </td>

                        <td><%= book.getAuthor() %></td>

                        <td>₹<%= book.getPrice() %></td>

                        <td><%= book.getCategory() %></td>

                        <td>
                            <% if ("Available".equalsIgnoreCase(book.getAvailability())) { %>
                                <span class="status available">Available</span>
                            <% } else { %>
                                <span class="status unavailable">Unavailable</span>
                            <% } %>
                        </td>

                        <td>
                            <div class="actions">

                                <a class="edit-btn"
                                   href="<%= request.getContextPath() %>/BookServlet?action=edit&id=<%= book.getId() %>">
                                    Edit
                                </a>

                                <form class="delete-form"
                                      action="<%= request.getContextPath() %>/BookServlet"
                                      method="post"
                                      onsubmit="return confirm('Are you sure you want to delete this book?');">

                                    <input type="hidden" name="action" value="delete">

                                    <input type="hidden" name="id"
                                           value="<%= book.getId() %>">

                                    <button type="submit" class="delete-btn">
                                        Delete
                                    </button>

                                </form>

                            </div>
                        </td>
                    </tr>

                <%     }
                   } else { %>

                    <tr>
                        <td colspan="7">
                            <div class="empty">
                                <div class="empty-icon">📚</div>
                                <h3>No Books Found</h3>
                                <p>Your search returned no records, or your library is empty.</p>
                            </div>
                        </td>
                    </tr>

                <% } %>

                </tbody>

            </table>

        </div>
    </div>

</div>

<footer class="footer">
    © 2026 BookSpace | Library Management System
</footer>

</body>
</html>
