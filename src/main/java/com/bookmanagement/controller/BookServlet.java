
package com.bookmanagement.controller;

import java.io.IOException;
import java.math.BigDecimal;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.bookmanagement.dao.BookDAO;
import com.bookmanagement.model.Book;

@WebServlet("/BookServlet")
public class BookServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private BookDAO bookDAO;

    @Override
    public void init() throws ServletException {
        bookDAO = new BookDAO();
    }

    // Check whether the user is logged in
    private boolean isLoggedIn(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        return session != null &&
               Boolean.TRUE.equals(session.getAttribute("loggedIn"));
    }

    // Check whether the logged-in user is an ADMIN
    private boolean isAdmin(HttpServletRequest request) {

        HttpSession session = request.getSession(false);

        return session != null &&
               "ADMIN".equalsIgnoreCase(
                   String.valueOf(session.getAttribute("userRole")));
    }

    // Server-side validation
    private boolean isValidBook(Book book) {

        if (book.getBookName() == null ||
            book.getBookName().trim().length() < 2 ||
            book.getBookName().trim().length() > 100) {
            return false;
        }

        if (book.getAuthor() == null ||
            book.getAuthor().trim().length() < 2 ||
            book.getAuthor().trim().length() > 100) {
            return false;
        }

        if (book.getPrice() == null ||
            book.getPrice().compareTo(BigDecimal.ZERO) <= 0 ||
            book.getPrice().compareTo(
                new BigDecimal("99999999.99")) > 0) {
            return false;
        }

        String[] validCategories = {
            "Programming", "Science", "Biography",
            "Fiction", "History", "Other"
        };

        boolean validCategory = false;

        for (String category : validCategories) {
            if (category.equals(book.getCategory())) {
                validCategory = true;
                break;
            }
        }

        if (!validCategory) {
            return false;
        }

        return "Available".equals(book.getAvailability()) ||
               "Unavailable".equals(book.getAvailability());
    }

    // Store success and error messages
    private void setMessage(HttpSession session,
                            String message,
                            String type) {

        session.setAttribute("message", message);
        session.setAttribute("messageType", type);
    }

    // Handle GET requests
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        if (!isLoggedIn(request)) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if (action == null || action.equals("list")) {

            request.setAttribute("books", bookDAO.getAllBooks());

            request.getRequestDispatcher("/viewBooks.jsp")
                   .forward(request, response);

        } else if (action.equals("search")) {

            String keyword = request.getParameter("keyword");

            request.setAttribute("books",
                bookDAO.searchBooks(keyword == null ? "" : keyword));

            request.getRequestDispatcher("/viewBooks.jsp")
                   .forward(request, response);

        } else if (action.equals("edit")) {

            // Only ADMIN can open the edit page
            if (!isAdmin(request)) {
                response.sendError(
                    HttpServletResponse.SC_FORBIDDEN,
                    "Access denied. Only Admin can edit books.");
                return;
            }

            try {

                int id = Integer.parseInt(request.getParameter("id"));

                Book book = bookDAO.getBookById(id);

                if (book == null) {
                    response.sendError(
                        HttpServletResponse.SC_NOT_FOUND,
                        "Book not found");
                    return;
                }

                request.setAttribute("book", book);

                request.getRequestDispatcher("/editBook.jsp")
                       .forward(request, response);

            } catch (NumberFormatException e) {

                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid book ID");
            }

        } else {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid action");
        }
    }

    // Handle POST requests
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        if (!isLoggedIn(request)) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp");
            return;
        }

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        // Only ADMIN can add, update or delete books
        if ("add".equals(action) ||
            "update".equals(action) ||
            "delete".equals(action)) {

            if (!isAdmin(request)) {
                response.sendError(
                    HttpServletResponse.SC_FORBIDDEN,
                    "Access denied. Only Admin can manage books.");
                return;
            }
        }

        HttpSession session = request.getSession();

        try {

            // ADD BOOK
            if ("add".equals(action)) {

                Book book = new Book();

                book.setBookName(request.getParameter("bookName"));
                book.setAuthor(request.getParameter("author"));

                String price = request.getParameter("price");

                if (price == null || price.trim().isEmpty()) {
                    throw new NumberFormatException();
                }

                book.setPrice(new BigDecimal(price.trim()));
                book.setCategory(request.getParameter("category"));
                book.setAvailability(
                    request.getParameter("availability"));

                if (!isValidBook(book)) {

                    setMessage(session,
                        "Invalid input! Please check all book details.",
                        "error");

                    response.sendRedirect(
                        request.getContextPath() + "/addBook.jsp");
                    return;
                }

                boolean success = bookDAO.addBook(book);

                if (success) {
                    setMessage(session,
                        "Book added successfully!", "success");
                } else {
                    setMessage(session,
                        "Unable to add book. Please try again.",
                        "error");
                }

                response.sendRedirect(
                    request.getContextPath() + "/dashboard");
                return;
            }

            // UPDATE BOOK
            else if ("update".equals(action)) {

                Book book = new Book();

                int id = Integer.parseInt(request.getParameter("id"));

                book.setId(id);
                book.setBookName(request.getParameter("bookName"));
                book.setAuthor(request.getParameter("author"));

                String price = request.getParameter("price");

                if (price == null || price.trim().isEmpty()) {
                    throw new NumberFormatException();
                }

                book.setPrice(new BigDecimal(price.trim()));
                book.setCategory(request.getParameter("category"));
                book.setAvailability(
                    request.getParameter("availability"));

                if (!isValidBook(book)) {

                    setMessage(session,
                        "Invalid book details! Please check your inputs.",
                        "error");

                    response.sendRedirect(
                        request.getContextPath()
                        + "/BookServlet?action=edit&id=" + id);
                    return;
                }

                boolean success = bookDAO.updateBook(book);

                if (success) {
                    setMessage(session,
                        "Book updated successfully!", "success");
                } else {
                    setMessage(session,
                        "Unable to update book. Please try again.",
                        "error");
                }

                response.sendRedirect(
                    request.getContextPath() + "/dashboard");
                return;
            }

            // DELETE BOOK
            else if ("delete".equals(action)) {

                int id = Integer.parseInt(request.getParameter("id"));

                boolean success = bookDAO.deleteBook(id);

                if (success) {
                    setMessage(session,
                        "Book deleted successfully!", "success");
                } else {
                    setMessage(session,
                        "Unable to delete book. Please try again.",
                        "error");
                }

                response.sendRedirect(
                    request.getContextPath() + "/dashboard");
                return;
            }

            else {

                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid action");
                return;
            }

        } catch (NumberFormatException e) {

            setMessage(session,
                "Invalid book ID or price. Please enter valid values.",
                "error");

            if ("add".equals(action)) {

                response.sendRedirect(
                    request.getContextPath() + "/addBook.jsp");

            } else if ("update".equals(action)) {

                String id = request.getParameter("id");

                response.sendRedirect(
                    request.getContextPath()
                    + "/BookServlet?action=edit&id=" + id);

            } else {

                response.sendRedirect(
                    request.getContextPath() + "/dashboard");
            }
        }
    }
}
