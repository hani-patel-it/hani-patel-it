# Sample Reports and Business Questions

Run the matching query in `sql/employee_management.sql` to answer each question.

## 1. Which employees work in IT?

Use an `INNER JOIN` between `employees` and `departments`, then filter the department name to `IT`.

Expected employees: Aarav Shah, Maya Patel, and Ethan Miller.

## 2. Which employees earn more than 50,000?

Use `WHERE salary > 50000` and sort by salary in descending order.

## 3. How many employees are in each department?

Use `COUNT()` with `GROUP BY`. A `LEFT JOIN` keeps departments in the report even if they have no employees.

Expected counts:
- IT: 3
- Human Resources: 2
- Operations: 2
- Finance: 1

## 4. What is the average salary by department?

Use `AVG()` with `GROUP BY`, and `ROUND()` to show two decimal places.

## 5. Which employees were hired after January 1, 2023?

Use a date condition in the `WHERE` clause: `hire_date > '2023-01-01'`.

## SQL concepts used

| SQL concept | Purpose |
|---|---|
| `CREATE DATABASE` | Creates a database |
| `CREATE TABLE` | Defines table columns and rules |
| `PRIMARY KEY` | Uniquely identifies each row |
| `FOREIGN KEY` | Connects related tables |
| `INSERT INTO` | Adds records |
| `SELECT` | Retrieves records |
| `WHERE` | Filters records |
| `ORDER BY` | Sorts records |
| `JOIN` | Combines related tables |
| `GROUP BY` | Groups records for summaries |
| `COUNT`, `AVG`, `MAX`, `MIN` | Calculates summary values |
