
package com.bookmanagement.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL =
        "jdbc:mysql://localhost:3306/book_management1";

    private static final String USERNAME = "root";

    // Read the password from a Windows environment variable
    private static final String PASSWORD =
        System.getenv("BOOKSPACE_DB_PASSWORD");

    public static Connection getConnection() {

        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            if (PASSWORD == null || PASSWORD.isEmpty()) {
                throw new SQLException(
                    "BOOKSPACE_DB_PASSWORD environment variable is not set."
                );
            }

            con = DriverManager.getConnection(
                URL, USERNAME, PASSWORD
            );

            System.out.println("Database Connected Successfully!");

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }

        return con;
    }
}
