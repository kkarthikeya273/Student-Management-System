CREATE DATABASE IF NOT EXISTS student_management;
USE student_management;

CREATE TABLE IF NOT EXISTS students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    course VARCHAR(100) NOT NULL,
    study_year TINYINT NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Optional sample records:
INSERT IGNORE INTO students (name, email, course, study_year) VALUES
('Aarav Sharma', 'aarav@example.com', 'B.Tech CSE', 3),
('Priya Reddy', 'priya@example.com', 'B.Tech IT', 4);
