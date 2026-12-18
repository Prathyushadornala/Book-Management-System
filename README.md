# BookSpace – Book Management System

A Java Full Stack web application for managing book records, featuring user registration, login authentication, role-based access, book management, and book search functionality.

---

## 1. Project Overview

**BookSpace – Book Management System** is a web-based application developed using Java Full Stack technologies. It provides a centralized platform for managing book records and allows users to browse and search for books.

In traditional book management processes, maintaining book information manually can make searching, updating, and organizing records time-consuming.

BookSpace provides a digital solution with two different user roles:

- Administrator
- User

Administrators can manage the book collection by adding, viewing, searching, updating, and deleting book records.

Registered users can create accounts, log in, access their dashboard, browse available books, and search for books.

The application uses Java Servlets and JSP for request processing and presentation, JDBC for database connectivity, and MySQL for data storage.

## 2. Project Information

| Details | Information |
|---|---|
| Project Name | BookSpace – Book Management System |
| Project Type | Java Full Stack Web Application |
| Domain | Book Management |
| Architecture | MVC-based structure with DAO |
| Backend | Java, Servlets, JDBC |
| Frontend | JSP, HTML, CSS |
| Database | MySQL |
| Server | Apache Tomcat 9 |
| IDE | Eclipse IDE |
| Version Control | Git and GitHub |

## 3. Objectives

The main objectives of this project are:

1. Develop a user-friendly book management application.
2. Provide separate access for administrators and users.
3. Allow users to register and log in securely.
4. Allow administrators to add new book records.
5. Display all available book records.
6. Provide book search functionality.
7. Allow administrators to update book information.
8. Allow administrators to delete book records.
9. Store user and book information in MySQL.
10. Apply Java Full Stack development concepts in a practical project.

## 4. Technology Stack

### Backend Technologies

| Technology | Purpose |
|---|---|
| Java | Core programming language |
| Java Servlets | Handles HTTP requests and responses |
| JDBC | Connects Java applications with MySQL |
| JavaBeans | Represents application data |
| MVC Architecture | Separates application responsibilities |
| DAO Pattern | Separates database operations |

### Frontend Technologies

| Technology | Purpose |
|---|---|
| HTML5 | Web page structure |
| CSS3 | Styling and page layout |
| JSP | Dynamic server-side web pages |
| JavaScript | Client-side functionality, where used |

### Database

| Technology | Purpose |
|---|---|
| MySQL | Relational database |
| MySQL Connector/J | JDBC driver for database connectivity |

### Development Environment

| Software | Version / Details |
|---|---|
| Java | JDK compatible with project configuration |
| Apache Tomcat | 9.x |
| Eclipse IDE | Java Web Development |
| MySQL Server | Installed local server |
| MySQL Connector/J | 26.10.0 |

**Note:** The project uses the `javax.servlet` API and is configured for Apache Tomcat 9.

## 5. Application Features

### Administrator Module

- Administrator login.
- Admin dashboard.
- View book statistics.
- Add new books.
- View all book records.
- Search books.
- Update existing book details.
- Delete book records.
- Manage book availability.

### User Module

- User registration.
- User login.
- User dashboard.
- Browse available books.
- Search for books.
- View book information.
- Logout functionality.

## 6. CRUD Operations

CRUD stands for Create, Read, Update, and Delete.

The application implements CRUD operations for book management.

### CREATE

- Administrator adds a new book.
- Book details are inserted into the MySQL database.

SQL operation: `INSERT`

### READ

- Display all book records.
- Search for books.
- Display book details.
- Retrieve dashboard information.

SQL operation: `SELECT`

### UPDATE

- Administrator edits existing book details.
- Updates book name, author, price, category, or availability.

SQL operation: `UPDATE`

### DELETE

- Administrator deletes a selected book.
- The selected record is removed from the database.

SQL operation: `DELETE`

## 7. Project Architecture

The application follows a layered structure based on MVC and the DAO design pattern.

```text
              USER / BROWSER
                    |
                    v
                JSP PAGES
                    |
                    v
             SERVLET CONTROLLER
                    |
                    v
                 DAO LAYER
                    |
                    v
                   JDBC
                    |
                    v
              MYSQL DATABASE
```

### Architecture Explanation

**1. Presentation Layer**

JSP pages display forms, dashboards, book details, and messages.

**2. Controller Layer**

Servlets receive HTTP requests, process user actions, and control application navigation.

**3. DAO Layer**

The DAO layer contains database operations used to insert, retrieve, update, and delete book records.

**4. Model Layer**

Model classes represent application data, such as Book and User.

**5. Database Layer**

MySQL stores user accounts and book information.

## 8. Internal Working Flow

### User Registration

```text
User opens registration page
          |
          v
Fills registration form
          |
          v
     AuthServlet
          |
          v
   Validate User Details
          |
          v
    Database Operation
          |
          v
     MySQL Database
          |
          v
 Registration Confirmation
          |
          v
       Login Page
```

### User Login

```text
User enters email and password
              |
              v
          AuthServlet
              |
              v
       Validate Credentials
              |
              v
         MySQL Database
              |
              v
         Check User Role
              |
         +----+----+
         |         |
         v         v
        USER      ADMIN
         |         |
         v         v
   User Dashboard  Admin Dashboard
```

### Add Book

```text
Admin Dashboard
       |
       v
   Add Book Page
       |
       v
   Enter Book Details
       |
       v
    BookServlet
       |
       v
     BookDAO
       |
       v
   JDBC PreparedStatement
       |
       v
    MySQL Database
       |
       v
  Book Added Successfully
```

### Update and Delete Book

```text
Admin Dashboard
       |
       v
   View Book List
       |
       v
 Select Book Record
       |
       +----------------+
       |                |
       v                v
   Edit Book        Delete Book
       |                |
       v                v
  BookServlet       BookServlet
       |                |
       v                v
    BookDAO          BookDAO
       |                |
       v                v
   MySQL UPDATE     MySQL DELETE
```

## 9. Project Folder Structure

```text
BookManagementSystem1/
│
├── src/
│   └── main/
│       │
│       ├── java/
│       │   └── com/bookmanagement/
│       │       │
│       │       ├── controller/
│       │       │   ├── AuthServlet.java
│       │       │   ├── BookServlet.java
│       │       │   └── DashboardServlet.java
│       │       │
│       │       ├── dao/
│       │       │   └── BookDAO.java
│       │       │
│       │       ├── listener/
│       │       │   ├── AppContextListener.java
│       │       │   └── SessionTrackerListener.java
│       │       │
│       │       ├── model/
│       │       │   ├── Book.java
│       │       │   └── User.java
│       │       │
│       │       └── util/
│       │           ├── DBConnection.java
│       │           └── DBTest.java
│       │
│       └── webapp/
│           │
│           ├── WEB-INF/
│           │   ├── lib/
│           │   │   └── mysql-connector-j-26.10.0.jar
│           │   └── web.xml
│           │
│           ├── addBook.jsp
│           ├── editBook.jsp
│           ├── index.jsp
│           ├── login.jsp
│           ├── register.jsp
│           ├── userDashboard.jsp
│           └── viewBooks.jsp
│
├── .classpath
├── .gitignore
└── .project
```

## 10. Database Design

**Database Name:**

```sql
book_management1
```

The application uses two primary tables.

### Users Table

Stores administrator and registered user account information.

| Column | Description |
|---|---|
| id | Unique user ID |
| full_name | User's full name |
| email | Login email |
| password_hash | Hashed password |
| password_salt | Salt used for password hashing |
| role | USER or ADMIN |

### Books Table

Stores book information.

| Column | Description |
|---|---|
| id | Unique book ID |
| book_name | Name of the book |
| author | Book author |
| price | Book price |
| category | Book category |
| availability | Available or other availability status |

### Database Creation SQL

```sql
CREATE DATABASE book_management1;

USE book_management1;

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    password_salt VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'USER'
);

CREATE TABLE books (
    id INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    category VARCHAR(50),
    availability VARCHAR(20) DEFAULT 'Available'
);
```

## 11. User Role Management

The application supports two roles.

| Role | Permissions |
|---|---|
| ADMIN | Manage book records and access the admin dashboard |
| USER | Browse and search books through the user dashboard |

The application uses role-based access checks to prevent regular users from accessing administrator-only operations.

## 12. Java Concepts Used

The project demonstrates the following Java concepts:

- Classes and Objects.
- Encapsulation.
- Constructors.
- Getters and Setters.
- Packages.
- Exception Handling.
- Collections, where used.
- JDBC.
- PreparedStatement.
- ResultSet.
- Connection Management.
- Servlet Request and Response.
- HttpSession.
- RequestDispatcher.
- sendRedirect().
- MVC Architecture.
- DAO Design Pattern.
- CRUD Operations.

## 13. JDBC Concepts Used

JDBC stands for Java Database Connectivity.

It allows Java applications to interact with relational databases.

The project uses:

- `DriverManager`
- `Connection`
- `PreparedStatement`
- `ResultSet`
- `SQLException`

### Typical JDBC Flow

```text
Create Database Connection
          |
          v
 Prepare SQL Statement
          |
          v
 Set Query Parameters
          |
          v
 Execute SQL Query
          |
          v
 Process ResultSet
          |
          v
 Close Resources
```

PreparedStatement is used for parameterized SQL operations.

## 14. Servlet and JSP Concepts Used

### Servlets

Servlets process incoming HTTP requests and generate responses.

The project uses:

- HttpServlet
- doGet()
- doPost()
- HttpServletRequest
- HttpServletResponse
- HttpSession
- RequestDispatcher
- sendRedirect()

### JSP

JavaServer Pages are used to build dynamic web pages.

JSP pages display:

- Registration forms.
- Login forms.
- Administrator dashboard.
- User dashboard.
- Add book form.
- Edit book form.
- Book list.
- Success and error messages.

### Request Forwarding and Redirection

**Forward:** Transfers a request internally to another resource on the server.

**Redirect:** Sends a response to the browser instructing it to make a new request to another URL.

## 15. Authentication and Security

The application provides authentication and role-based access.

Security features include:

- User registration and login.
- Session-based authentication.
- Role-based authorization.
- Password hashing using PBKDF2WithHmacSHA256.
- Random salt for password hashing.
- PreparedStatement for database queries.
- Database credentials stored using a Windows environment variable.

The database password is read through:

```java
System.getenv("BOOKSPACE_DB_PASSWORD");
```

This avoids hard-coding the actual database password in the Java source code.

**Security note:** Production deployment should also include HTTPS, CSRF protection, secure cookie settings, and appropriate session and input-validation controls.

## 16. Installation and Execution

### Prerequisites

Install the following:

1. JDK compatible with the project.
2. Eclipse IDE for Enterprise Java and Web Development.
3. Apache Tomcat 9.
4. MySQL Server.
5. MySQL Connector/J.
6. Git.

### Step 1: Clone the Repository

Open Command Prompt or Git Bash.

```bash
git clone https://github.com/Prathyushadornala/Book-Management-System.git
```

### Step 2: Open the Project in Eclipse

1. Start Eclipse.
2. Select the workspace.
3. Select File → Import.
4. Choose General → Existing Projects into Workspace.
5. Browse to the cloned project folder.
6. Select the project.
7. Click Finish.

### Step 3: Create the Database

Open MySQL Workbench.

Execute:

```sql
CREATE DATABASE book_management1;

USE book_management1;
```

Create the `users` and `books` tables using the SQL provided in Section 10.

### Step 4: Configure Database Credentials

Open:

```text
com.bookmanagement.util.DBConnection.java
```

The project reads the database password from the Windows environment variable:

```java
System.getenv("BOOKSPACE_DB_PASSWORD");
```

Set the environment variable on your machine to the password for the MySQL account configured in the project.

Restart Eclipse after setting the environment variable.

Do not publish real database credentials on GitHub.

### Step 5: Verify Dependencies

Ensure MySQL Connector/J is available in:

```text
WEB-INF/lib/
    mysql-connector-j-26.10.0.jar
```

### Step 6: Configure Tomcat

1. Open the Eclipse Servers view.
2. Configure Apache Tomcat 9.
3. Add the BookManagementSystem1 project.
4. Start the server.

### Step 7: Run the Application

Right-click the project:

```text
Run As
   |
   v
Run on Server
   |
   v
Apache Tomcat 9
```

### Step 8: Open in Browser

Development URL:

```text
http://localhost:5220/BookManagementSystem1/
```

The actual URL depends on the Tomcat port and application context path configured on the machine.

## 17. Testing Scenarios

The following scenarios can be tested before project submission.

| Test Case | Expected Result |
|---|---|
| User registration | Account created |
| Duplicate email registration | Registration rejected |
| Valid user login | User dashboard |
| Invalid login | Login error |
| Valid admin login | Admin dashboard |
| Add book | New book inserted |
| View books | Book records displayed |
| Search book | Matching records displayed |
| Update book | Book details updated |
| Delete book | Selected record deleted |
| User accesses admin-only route | Access denied |
| Logout | Session invalidated |

## 18. Advantages

- Centralized book management.
- Separate administrator and user access.
- Easy book searching.
- Simple book record management.
- Database-based storage.
- Secure password storage approach.
- Practical implementation of Java Full Stack technologies.
- Improved organization of book information.

## 19. Limitations

- Designed primarily for book record management.
- No borrowing and return management in the current scope.
- No automated email notifications.
- No cloud deployment in the current development setup.
- Additional production-level security and scalability improvements are required.

## 20. Future Enhancements

Possible future improvements include:

1. Book cover image uploads.
2. Advanced book filtering.
3. Pagination for large book collections.
4. Book borrowing and return management.
5. Book reservation functionality.
6. Email notifications.
7. Admin activity logs.
8. Cloud deployment.
9. Improved reporting and analytics.

## 21. Learning Outcomes

Through this project, the following practical skills are demonstrated:

- Java application development.
- Web development using JSP and Servlets.
- Database connectivity using JDBC.
- MySQL database design.
- MVC architecture.
- DAO design pattern.
- CRUD operations.
- Session management.
- Password hashing.
- Role-based access control.
- Exception handling.
- Git and GitHub.
- Debugging and deployment using Tomcat.

## 22. Conclusion

BookSpace – Book Management System demonstrates the practical use of Java Full Stack technologies to develop a database-driven web application.

It provides administrator-based book management and user-based book browsing functionality.

The project applies Java, JSP, Servlets, JDBC, MySQL, MVC architecture, DAO design pattern, authentication, session management, and CRUD operations in a practical development environment.

It provides a foundation for developing more advanced book and library management applications.

---

## Project Credits

**Project:** BookSpace – Book Management System

**Developed By:** Prathyusha

**Technologies:** Java, JSP, Servlets, JDBC, MySQL

**Server:** Apache Tomcat 9

**Repository:** https://github.com/Prathyushadornala/Book-Management-System
