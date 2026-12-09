-- Employee Management System
-- Beginner portfolio project | MySQL 8+
-- All names and records below are fictional sample data.

CREATE DATABASE IF NOT EXISTS employee_management;
USE employee_management;

-- Recreate project tables so this script can be run again from a clean state.
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    location VARCHAR(50) NOT NULL
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    hire_date DATE NOT NULL,
    salary DECIMAL(10, 2) NOT NULL,
    department_id INT NOT NULL,
    CONSTRAINT chk_employee_salary CHECK (salary >= 0),
    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

-- Add sample departments.
INSERT INTO departments (department_id, department_name, location) VALUES
(1, 'IT', 'Houston'),
(2, 'Human Resources', 'Dallas'),
(3, 'Finance', 'Austin'),
(4, 'Operations', 'Houston');

-- Add fictional sample employees.
INSERT INTO employees
(employee_id, first_name, last_name, email, hire_date, salary, department_id)
VALUES
(101, 'Aarav', 'Shah', 'aarav.shah@example.com', '2022-03-14', 62000.00, 1),
(102, 'Maya', 'Patel', 'maya.patel@example.com', '2023-06-01', 54000.00, 1),
(103, 'Liam', 'Brown', 'liam.brown@example.com', '2021-11-08', 58000.00, 2),
(104, 'Sofia', 'Garcia', 'sofia.garcia@example.com', '2024-01-15', 51000.00, 3),
(105, 'Noah', 'Wilson', 'noah.wilson@example.com', '2020-08-24', 68000.00, 4),
(106, 'Anaya', 'Desai', 'anaya.desai@example.com', '2023-09-18', 49000.00, 2),
(107, 'Ethan', 'Miller', 'ethan.miller@example.com', '2022-12-05', 72000.00, 1),
(108, 'Isabella', 'Davis', 'isabella.davis@example.com', '2024-04-22', 46000.00, 4);

-- 1. Display all employees.
SELECT * FROM employees;

-- 2. Display employee names and salaries, highest salary first.
SELECT first_name, last_name, salary
FROM employees
ORDER BY salary DESC;

-- 3. Find employees in the IT department.
SELECT e.employee_id, e.first_name, e.last_name, d.department_name
FROM employees AS e
JOIN departments AS d
    ON e.department_id = d.department_id
WHERE d.department_name = 'IT';

-- 4. Find employees earning more than 50,000.
SELECT first_name, last_name, salary
FROM employees
WHERE salary > 50000
ORDER BY salary DESC;

-- 5. Count employees in each department.
SELECT d.department_name, COUNT(e.employee_id) AS employee_count
FROM departments AS d
LEFT JOIN employees AS e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY employee_count DESC;

-- 6. Calculate average salary by department.
SELECT d.department_name, ROUND(AVG(e.salary), 2) AS average_salary
FROM departments AS d
JOIN employees AS e
    ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
ORDER BY average_salary DESC;

-- 7. Find employees hired after January 1, 2023.
SELECT first_name, last_name, hire_date
FROM employees
WHERE hire_date > '2023-01-01'
ORDER BY hire_date;

-- 8. Show the highest and lowest salaries.
SELECT
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employees;

-- 9. Example update (run only when you want to change the sample record).
-- UPDATE employees
-- SET salary = 56000.00
-- WHERE employee_id = 102;

-- 10. Example delete (commented out to protect the sample data).
-- DELETE FROM employees
-- WHERE employee_id = 108;
