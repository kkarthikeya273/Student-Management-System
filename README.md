# Student Management System

A Java Servlet + HTML5/CSS3 + JavaScript + MySQL web application for managing student records. It includes an admin login and full CRUD (Create, Read, Update, Delete) operations.

## Features
- Admin login and logout using an HTTP session
- Add, list, search, update and delete student records
- MySQL persistence using JDBC and prepared statements
- Responsive HTML/CSS dashboard
- Duplicate email validation

## Technology stack
- Java 17
- Jakarta Servlet 6
- Apache Tomcat 10.1+
- Maven
- MySQL 8+
- HTML5, CSS3 and JavaScript

## Requirements
Install JDK 17+, Apache Maven, MySQL 8+, and Apache Tomcat 10.1+. Eclipse IDE for Enterprise Java and Web Developers is recommended.

## Database setup
1. Start MySQL.
2. Open MySQL Workbench or a MySQL terminal.
3. Run the complete `database.sql` script.
4. By default the application connects to `jdbc:mysql://localhost:3306/student_management`, username `root`, and an empty password.

If your MySQL credentials differ, set these environment variables before starting Tomcat:
- `DB_URL` (optional; defaults to the URL above)
- `DB_USER` (defaults to `root`)
- `DB_PASSWORD` (defaults to empty)

## Admin login
Default demo credentials:
- Username: `admin`
- Password: `admin123`

For anything beyond local demonstration, change these values using environment variables:
- `ADMIN_USERNAME`
- `ADMIN_PASSWORD`

This starter project uses a simple environment-configured demo admin login. It is intended for learning and portfolio demonstration, not production deployment. A production application should store hashed passwords, add CSRF protection, enforce HTTPS, and use stronger session/security settings.

## Run with Maven and Tomcat
1. Import this folder into Eclipse as an **Existing Maven Project**.
2. Confirm the project uses JDK 17.
3. Run `mvn clean package` from the project folder.
4. The WAR file will be created at `target/student-management-system.war`.
5. Deploy that WAR to Apache Tomcat 10.1+ (or add the project to Tomcat from Eclipse).
6. Start Tomcat and open `http://localhost:8080/student-management-system/`.

The login page is `index.html`. After login, the dashboard opens automatically.

## Push to GitHub
1. Create a new **Public** repository on GitHub named `student-management-system`. Do not add a README or `.gitignore` if you are uploading this folder as-is.
2. Extract the ZIP file on your computer.
3. Open the extracted folder in GitHub Desktop, choose **Create a repository**, or use a terminal in this folder:
   ```bash
   git init
   git add .
   git commit -m "Add Student Management System"
   git branch -M main
   git remote add origin https://github.com/YOUR-USERNAME/student-management-system.git
   git push -u origin main
   ```
4. Replace `YOUR-USERNAME` with your GitHub username.

## Project structure
```text
Student-Management-System/
├── pom.xml
├── database.sql
├── README.md
├── .gitignore
└── src/main/
    ├── java/com/example/sms/
    │   ├── ApiServlet.java
    │   └── Database.java
    └── webapp/
        ├── index.html
        ├── dashboard.html
        ├── style.css
        └── app.js
```
