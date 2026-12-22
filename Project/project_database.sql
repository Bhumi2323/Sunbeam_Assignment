create database Cousre_Management;
use Cousre_Management;
CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    description TEXT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    total_planned_hours DECIMAL(6,2) NOT NULL,
    status ENUM('Planned','Ongoing','Completed','Cancelled')
        NOT NULL DEFAULT 'Planned',

    CONSTRAINT chk_course_hours
        CHECK (total_planned_hours > 0),

    CONSTRAINT chk_course_dates
        CHECK (end_date >= start_date)
);

CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    designation VARCHAR(100) NULL,
    role ENUM('Admin','Staff','Manager') NOT NULL,
    status ENUM('Active','Inactive')
        DEFAULT 'Active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Modules (
    module_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT NOT NULL,
    module_name VARCHAR(100) NOT NULL,
    description TEXT NULL,
    planned_hours DECIMAL(6,2) NOT NULL,
    status ENUM('Pending','Ongoing','Completed')
        DEFAULT 'Pending',

    CONSTRAINT chk_module_hours
        CHECK (planned_hours > 0),

    CONSTRAINT fk_module_course
        FOREIGN KEY (course_id)
        REFERENCES Courses(course_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Schedules (
    schedule_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT NOT NULL,
    module_id INT NOT NULL,
    staff_id INT NOT NULL,
    schedule_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    session_type ENUM('Lecture','Practical','Workshop','Assessment')
        NOT NULL,
    topic VARCHAR(200) NOT NULL,
    status ENUM('Scheduled','Completed','Cancelled')
        DEFAULT 'Scheduled',
    created_by INT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_schedule_time
        CHECK (end_time > start_time),

    CONSTRAINT fk_schedule_course
        FOREIGN KEY (course_id)
        REFERENCES Courses(course_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_schedule_module
        FOREIGN KEY (module_id)
        REFERENCES Modules(module_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_schedule_staff
        FOREIGN KEY (staff_id)
        REFERENCES Users(user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_schedule_creator
        FOREIGN KEY (created_by)
        REFERENCES Users(user_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);

CREATE TABLE Teaching_logs (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    schedule_id INT NOT NULL,
    staff_id INT NOT NULL,
    topics_covered TEXT NOT NULL,
    actual_start_time TIME NOT NULL,
    actual_end_time TIME NOT NULL,
    hours_completed DECIMAL(6,2) NOT NULL,
    status ENUM('Submitted','Approved','Rejected')
        DEFAULT 'Submitted',
    reviewed_by INT NULL,
    rejection_reason TEXT NULL,
    reviewed_at DATETIME NULL,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_completed_hours
        CHECK (hours_completed > 0),

    CONSTRAINT chk_actual_time
        CHECK (actual_end_time > actual_start_time),

    CONSTRAINT fk_log_schedule
        FOREIGN KEY (schedule_id)
        REFERENCES Schedules(schedule_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_log_staff
        FOREIGN KEY (staff_id)
        REFERENCES Users(user_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_log_reviewer
        FOREIGN KEY (reviewed_by)
        REFERENCES Users(user_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL
);
INSERT INTO Courses
(course_name, description, start_date, end_date, total_planned_hours, status)
VALUES
('Python Programming', 'Learn Python from basics to advanced', '2026-01-01', '2026-03-31', 60.00, 'Ongoing'),
('Java Development', 'Core Java and Advanced Java', '2026-02-01', '2026-05-31', 80.00, 'Planned'),
('Web Development', 'HTML, CSS, JavaScript and PHP', '2026-01-15', '2026-04-15', 70.00, 'Ongoing'),
('Database Management', 'Learn SQL and MySQL', '2025-09-01', '2025-12-31', 50.00, 'Completed'),
('Data Science', 'Python, Statistics and Machine Learning', '2026-03-01', '2026-06-30', 100.00, 'Planned');

INSERT INTO Users
(name, email, password, phone, designation, role, status)
VALUES
('Rahul Sharma', 'rahul@gmail.com', 'hashed_password_1', '9876543210', 'Senior Trainer', 'Admin', 'Active'),
('Priya Patel', 'priya@gmail.com', 'hashed_password_2', '9876543211', 'Python Trainer', 'Staff', 'Active'),
('Amit Kumar', 'amit@gmail.com', 'hashed_password_3', '9876543212', 'Java Trainer', 'Staff', 'Active'),
('Sneha Joshi', 'sneha@gmail.com', 'hashed_password_4', '9876543213', 'Web Developer Trainer', 'Staff', 'Active'),
('Vikas Mehta', 'vikas@gmail.com', 'hashed_password_5', '9876543214', 'Course Manager', 'Manager', 'Active');

INSERT INTO Modules
(course_id, module_name, description, planned_hours, status)
VALUES
(1, 'Python Basics', 'Variables, Data Types and Operators', 15.00, 'Completed'),
(1, 'Python OOP', 'Classes, Objects and Inheritance', 20.00, 'Ongoing'),
(2, 'Core Java', 'Java Fundamentals and OOP Concepts', 30.00, 'Pending'),
(3, 'HTML and CSS', 'Web Page Structure and Styling', 20.00, 'Completed'),
(3, 'JavaScript', 'JavaScript Programming Concepts', 25.00, 'Ongoing'),
(4, 'MySQL Basics', 'SQL Queries and Database Design', 25.00, 'Completed'),
(5, 'Machine Learning', 'Introduction to ML Algorithms', 40.00, 'Pending');

INSERT INTO Schedules
(course_id, module_id, staff_id, schedule_date, start_time, end_time, session_type, topic, status, created_by)
VALUES
(1, 1, 2, '2026-12-22', '09:00:00', '11:00:00', 'Lecture', 'Introduction to Python', 'Completed', 1),

(1, 2, 2, '2026-12-23', '10:00:00', '12:00:00', 'Practical', 'Python Classes and Objects', 'Scheduled', 1),

(2, 3, 3, '2026-12-24', '09:00:00', '11:00:00', 'Lecture', 'Java Fundamentals', 'Scheduled', 1),

(3, 4, 4, '2026-12-25', '11:00:00', '13:00:00', 'Workshop', 'HTML and CSS Basics', 'Scheduled', 5),

(3, 5, 4, '2026-12-26', '14:00:00', '16:00:00', 'Practical', 'JavaScript Basics', 'Scheduled', 5);

INSERT INTO Teaching_logs
(schedule_id, staff_id, topics_covered, actual_start_time, actual_end_time, hours_completed, status, reviewed_by, rejection_reason, reviewed_at)
VALUES
(1, 2, 'Introduction to Python, Variables and Data Types', '09:00:00', '11:00:00', 2.00, 'Approved', 1, NULL, '2026-12-22 12:00:00'),

(2, 2, 'Classes, Objects and Constructors', '10:00:00', '12:00:00', 2.00, 'Submitted', NULL, NULL, NULL),

(3, 3, 'Java Variables and Data Types', '09:00:00', '11:00:00', 2.00, 'Approved', 1, NULL, '2026-12-24 12:00:00'),

(4, 4, 'HTML Tags and CSS Selectors', '11:00:00', '13:00:00', 2.00, 'Rejected', 5, 'Topic coverage was incomplete', '2026-12-25 14:00:00');

SELECT * FROM Courses;

SELECT * FROM Users;

SELECT * FROM Modules;

show databases;

SELECT * FROM Schedules;

SELECT * FROM Teaching_logs;

