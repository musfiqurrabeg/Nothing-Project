CREATE DATABASE IF NOT EXISTS university_admission;
USE university_admission;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE universities (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    location VARCHAR(150),
    type VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE student_profiles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    ssc_gpa FLOAT,
    hsc_gpa FLOAT,
    ssc_group VARCHAR(50),
    hsc_group VARCHAR(50),
    year INT,
    CONSTRAINT fk_student_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE programs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    university_id INT NOT NULL,
    name VARCHAR(150) NOT NULL,
    min_ssc_gpa FLOAT,
    min_hsc_gpa FLOAT,
    group_required VARCHAR(50),
    application_fee FLOAT,
    CONSTRAINT fk_program_university
        FOREIGN KEY (university_id)
        REFERENCES universities(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE applications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    program_id INT NOT NULL,
    status VARCHAR(50),
    CONSTRAINT fk_application_student
        FOREIGN KEY (student_id)
        REFERENCES student_profiles(id)
        ON DELETE CASCADE,
    CONSTRAINT fk_application_program
        FOREIGN KEY (program_id)
        REFERENCES programs(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE payments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    application_id INT NOT NULL,
    amount FLOAT NOT NULL,
    status VARCHAR(50),
    CONSTRAINT fk_payment_application
        FOREIGN KEY (application_id)
        REFERENCES applications(id)
        ON DELETE CASCADE
) ENGINE=InnoDB;
