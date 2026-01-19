CREATE DATABASE Ecole;

CREATE TABLE Course(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    level VARCHAR(255)
);

CREATE TABLE Student(
    id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    birth_year INT,
    registration_year INT,
    course_id INT,
    FOREIGN KEY (course_id) REFERENCES Course(id)
);

CREATE TABLE Exam(
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    score DECIMAL(3,1),
    exam_type VARCHAR(255),
    exam_date DATE,
    FOREIGN KEY (student_id) REFERENCES Student(id),
    FOREIGN KEY (course_id) REFERENCES Course(id)
);