# Cloud-Based Student Management System

A Java Servlet web application for managing student records, with optional AWS cloud integration. The application uses HTML5, CSS3, JavaScript, Java 17, MySQL, and Jakarta Servlets.

## Features

- Admin login/logout and student CRUD (create, read, update, delete)
- Student records stored in MySQL; configure Amazon RDS for MySQL for a managed cloud database
- Optional student-document upload to a private Amazon S3 bucket (PDF/JPG/PNG, up to 5 MB)
- AWS SDK for Java v2 uses the default credential provider chain (recommended: an EC2 IAM instance role)
- Tomcat logs can be forwarded to Amazon CloudWatch using the included agent configuration
- Environment-based configuration; no AWS access keys or database passwords are stored in source code

## Technology stack

- Java 17, Jakarta Servlet 6, Apache Tomcat 10.1+
- HTML5, CSS3, JavaScript
- MySQL 8+ / Amazon RDS for MySQL
- AWS SDK for Java 2.x, Amazon S3, IAM, EC2, CloudWatch
- Maven

## Project structure

```text
Student-Management-System/
├── pom.xml
├── database.sql
├── README.md
├── CLOUD_DEPLOYMENT.md
├── .env.example
├── .gitignore
├── deployment/aws/
│   ├── s3-upload-policy.json
│   └── cloudwatch-agent.json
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

## Run locally

Requirements: JDK 17+, Maven, MySQL 8+, and Apache Tomcat 10.1+.

1. Create the database by running `database.sql` in MySQL Workbench or a MySQL terminal.
2. Configure `DB_URL`, `DB_USER`, `DB_PASSWORD`, `ADMIN_USERNAME`, and `ADMIN_PASSWORD` for Tomcat. For a local demo, the database defaults are `jdbc:mysql://localhost:3306/student_management`, user `root`, and an empty password. Change the demo admin password before use.
3. Build with `mvn clean package`.
4. Deploy `target/student-management-system.war` to Tomcat 10.1+.
5. Open `http://localhost:8080/student-management-system/`.

The sample login defaults are `admin` / `admin123` only for local demonstration. Set your own `ADMIN_USERNAME` and strong `ADMIN_PASSWORD` before deployment.

## Enable AWS cloud features

The project is cloud-ready but **is not automatically deployed or connected to an AWS account**. To enable cloud services:

1. Create Amazon RDS for MySQL and set `DB_URL`, `DB_USER`, and `DB_PASSWORD` to the RDS connection details.
2. Create a private S3 bucket with Block Public Access enabled. Set `AWS_REGION` and `S3_BUCKET`.
3. Attach an EC2 IAM role with the least-privilege permissions in `deployment/aws/s3-upload-policy.json` (replace the bucket placeholder). The application uses the role credentials automatically; do not put access keys in code.
4. Deploy the WAR to Tomcat on EC2.
5. Install the CloudWatch Agent and apply `deployment/aws/cloudwatch-agent.json` to collect Tomcat logs.

See [CLOUD_DEPLOYMENT.md](CLOUD_DEPLOYMENT.md) for detailed AWS setup, networking, security groups, and verification steps. `.env.example` lists the environment variables; copy values into your server configuration, but never commit real secrets.

## Important security note

This is an educational project, not production-ready software. Before handling real student information, add password hashing and a proper identity provider, CSRF protection, secure HTTPS session cookies, authorization roles, malware scanning for uploads, audit logging, backups, and privacy/retention controls. Keep the S3 bucket private. Do not upload real student data, credentials, `.env` files, or AWS access keys to GitHub.
