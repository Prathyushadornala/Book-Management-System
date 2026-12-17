## BookSpace - Book Management System
A web-based Book Management System developed using Java, JSP, Servlets, JDBC, and MySQL. The application provides separate Admin and User access with role-based authorization to manage and explore books.

## Technologies Used
- Frontend: HTML, CSS, JSP
- Backend: Core Java, Java Servlets
- Database: MySQL
- Database Connectivity: JDBC
- Server: Apache Tomcat 9
- IDE: Eclipse
- Version Control: Git and GitHub

## Features
### Admin
- Secure Admin login
- Admin dashboard with book statistics
- Add new books
- View all books
- Search books
- Update book details
- Delete books

### User
- User registration and login
- User dashboard
- Browse available books
- Search books
- View book details
- Secure logout

## Security Features
- Role-based access control for Admin and User
- Password hashing using PBKDF2WithHmacSHA256
- Random salt generation for password security
- Prepared statements to help prevent SQL injection
- Session-based authentication
- Server-side authorization checks

## Project Structure
```text
BookManagementSystem/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/bookmanagement/
│       │       ├── controller/
│       │       │   ├── AuthServlet.java
│       │       │   ├── BookServlet.java
│       │       │   └── DashboardServlet.java
│       │       ├── dao/
│       │       │   └── BookDAO.java
│       │       ├── listener/
│       │       │   ├── AppContextListener.java
│       │       │   └── SessionTrackerListener.java
│       │       ├── model/
│       │       │   ├── Book.java
│       │       │   └── User.java
│       │       └── util/
│       │           ├── DBConnection.java
│       │           └── DBTest.java
│       └── webapp/
│           ├── WEB-INF/
│           │   ├── lib/
│           │   └── web.xml
│           ├── addBook.jsp
│           ├── editBook.jsp
│           ├── index.jsp
│           ├── login.jsp
│           ├── register.jsp
│           ├── userDashboard.jsp
│           └── viewBooks.jsp
├── .gitignore
├── .classpath
└── .project
```
##Database Setup
Create a MySQL database:

CREATE DATABASE book_management1;
USE book_management1;
```

Create the users table:
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    password_salt VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'USER'
);

Create the books table:

CREATE TABLE books (
    id INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    category VARCHAR(50),
    availability VARCHAR(20) DEFAULT 'Available'
);

## How to Run the Project
1. Clone this repository:
   git clone https://github.com/Prathyushadornala/Book-Management-System.git

2. Import the project into Eclipse as an existing project.

3. Install and configure Apache Tomcat 9.

4. Create the MySQL database and tables using the SQL commands above.

5. Configure the database connection in DBConnection.java.

6. Set the Windows environment variable BOOKSPACE_DB_PASSWORD to your MySQL password.

7. Ensure the MySQL Connector/J library is available in the project's WEB-INF/lib folder.

8. Run the project on the Tomcat server.

9. Open the application:
   http://localhost:5220/BookManagementSystem1/

## Learning Outcomes
- Practical experience with Java Servlets and JSP.
- Implementing CRUD operations using JDBC.
- Connecting Java applications with MySQL.
- Implementing authentication and role-based authorization.
- Managing user sessions.
- Developing a dynamic web application.

## Author

Dornala Prathyusha

Java Full Stack Developer

GitHub: https://github.com/Prathyushadornala
