-- ==========================================
-- PART B: SQL CONSTRAINTS
-- ==========================================
-- 1. DATABASE CREATION AND SELECTION

DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;
SELECT DATABASE();

-- 2. PRIMARY KEY, NOT NULL AND UNIQUE

CREATE TABLE Departments (
    department_id INT,

    department_name VARCHAR(100) NOT NULL,

    CONSTRAINT pk_department
        PRIMARY KEY (department_id),

    CONSTRAINT uq_department_name
        UNIQUE (department_name)
);

DESC Departments;
SHOW CREATE TABLE Departments;

-- 3. AUTO_INCREMENT, PRIMARY KEY,
--    NOT NULL AND UNIQUE

CREATE TABLE Location (
    location_id INT AUTO_INCREMENT,

    location VARCHAR(30) NOT NULL,

    CONSTRAINT pk_location
        PRIMARY KEY (location_id),

    CONSTRAINT uq_location
        UNIQUE (location)
);

DESC Location;
SHOW CREATE TABLE Location;

-- 4. PRIMARY KEY, FOREIGN KEY,
--    CHECK AND DEFAULT

CREATE TABLE Employees (
    employee_id INT,

    employee_name VARCHAR(50) NOT NULL,

    gender ENUM('M', 'F'),

    age INT,

    hire_date DATE DEFAULT (CURRENT_DATE),

    designation VARCHAR(100),

    department_id INT,

    location_id INT,

    salary DECIMAL(10,2),

    CONSTRAINT pk_employee
        PRIMARY KEY (employee_id),

    CONSTRAINT chk_employee_age
        CHECK (age >= 18),

    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id)
        REFERENCES Departments(department_id),

    CONSTRAINT fk_employee_location
        FOREIGN KEY (location_id)
        REFERENCES Location(location_id)
);

DESC Employees;
SHOW CREATE TABLE Employees;

-- 5. VERIFY EMPLOYEE CONSTRAINTS

SELECT
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'employee'
AND TABLE_NAME = 'employees';

-- 6. VERIFY DEPARTMENT AND LOCATION CONSTRAINTS

SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'employee'
AND TABLE_NAME IN ('departments', 'location')
ORDER BY TABLE_NAME;

-- ==========================================
-- 7. INSERT VALID RECORDS AND VERIFY
-- ==========================================
-- Insert department records

INSERT INTO Departments
(department_id, department_name)
VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance');

-- Insert location records

INSERT INTO Location (location)
VALUES
('Chennai'),
('Bangalore'),
('Kochi');

-- Insert employee record

INSERT INTO Employees
(employee_id, employee_name, gender, age,
 designation, department_id, location_id, salary)
VALUES
(101, 'Arun Kumar', 'M', 25,
 'Software Engineer', 1, 1, 35000.00);

-- Verify inserted records

SELECT * FROM Departments;
SELECT * FROM Location;
SELECT * FROM Employees;
