-- ==========================================
-- PART A: DDL COMMANDS
-- ==========================================
-- 1. DATABASE CREATION AND SELECTION

DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;
SELECT DATABASE();

-- 2. CREATE TABLES

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE Location (
    location_id INT PRIMARY KEY,
    location VARCHAR(30)
);

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    gender ENUM('M', 'F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),

    FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),

    FOREIGN KEY (location_id)
        REFERENCES Location(location_id)
);

-- 3. VIEW TABLES AND STRUCTURE

SHOW TABLES;
DESC Departments;
DESC Location;
DESC Employees;
SHOW CREATE TABLE Employees;

-- 4. VIEW FOREIGN KEY DETAILS

SELECT
    CONSTRAINT_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'employee'
AND TABLE_NAME = 'employees'
AND REFERENCED_TABLE_NAME IS NOT NULL;

-- 5. ALTER TABLE COMMANDS
-- Add a new column

ALTER TABLE Employees
ADD COLUMN email VARCHAR(100);
DESC Employees;

-- Modify an existing column

ALTER TABLE Employees
MODIFY COLUMN designation VARCHAR(150);

-- Drop an existing column

ALTER TABLE Employees
DROP COLUMN age;

-- Rename an existing column

ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;
DESC Employees;

-- 6. RENAME TABLES

RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;
SHOW TABLES;

-- 7. TRUNCATE TABLE

TRUNCATE TABLE Employees;
SELECT * FROM Employees;
DESC Employees;

-- 8. DROP TABLE

DROP TABLE Employees;
SHOW TABLES;

-- 9. DROP DATABASE

DROP DATABASE employee;
SHOW DATABASES;


