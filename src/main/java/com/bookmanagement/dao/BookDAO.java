
package com.bookmanagement.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.bookmanagement.model.Book;
import com.bookmanagement.util.DBConnection;

public class BookDAO {

    // 1. Add a new book
    public boolean addBook(Book book) {

        String sql = "INSERT INTO books "
                + "(book_name, author, price, category, availability) "
                + "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, book.getBookName());
            ps.setString(2, book.getAuthor());
            ps.setBigDecimal(3, book.getPrice());
            ps.setString(4, book.getCategory());
            ps.setString(5, book.getAvailability());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // 2. Get all books
    public List<Book> getAllBooks() {

        List<Book> books = new ArrayList<>();

        String sql = "SELECT * FROM books ORDER BY id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                books.add(mapBook(rs));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return books;
    }

    // 3. Get book by ID
    public Book getBookById(int id) {

        String sql = "SELECT * FROM books WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapBook(rs);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    // 4. Update book
    public boolean updateBook(Book book) {

        String sql = "UPDATE books SET book_name=?, author=?, "
                + "price=?, category=?, availability=? WHERE id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, book.getBookName());
            ps.setString(2, book.getAuthor());
            ps.setBigDecimal(3, book.getPrice());
            ps.setString(4, book.getCategory());
            ps.setString(5, book.getAvailability());
            ps.setInt(6, book.getId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // 5. Delete book
    public boolean deleteBook(int id) {

        String sql = "DELETE FROM books WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // 6. Search books
    public List<Book> searchBooks(String keyword) {

        List<Book> books = new ArrayList<>();

        String sql = "SELECT * FROM books WHERE "
                + "book_name LIKE ? OR author LIKE ? "
                + "OR category LIKE ? ORDER BY id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            String search = "%" + keyword + "%";

            ps.setString(1, search);
            ps.setString(2, search);
            ps.setString(3, search);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    books.add(mapBook(rs));
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return books;
    }

    // Convert database row into Book object
    private Book mapBook(ResultSet rs) throws Exception {

        Book book = new Book();

        book.setId(rs.getInt("id"));
        book.setBookName(rs.getString("book_name"));
        book.setAuthor(rs.getString("author"));
        book.setPrice(rs.getBigDecimal("price"));
        book.setCategory(rs.getString("category"));
        book.setAvailability(rs.getString("availability"));

        return book;
    }

    // 7. Dashboard statistics
    public int getTotalBooks() {
        return getCount("SELECT COUNT(*) FROM books");
    }

    public int getAvailableBooks() {
        return getCount(
                "SELECT COUNT(*) FROM books WHERE availability='Available'");
    }

    public int getUnavailableBooks() {
        return getCount(
                "SELECT COUNT(*) FROM books WHERE availability='Unavailable'");
    }

    private int getCount(String sql) {

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                return rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return 0;
    }
}
