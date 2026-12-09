# Employee Management System (SQL)

A beginner-friendly relational database project built with MySQL. It demonstrates how a small organization can store employee and department information and answer common business questions with SQL.

## Project overview

This project creates a database with two related tables:

- `departments`: department names and locations
- `employees`: employee details, salary, hire date, and department assignment

The `employees.department_id` column links each employee to a department.

## What this project demonstrates

- Creating a database and tables
- Primary keys and foreign keys
- Inserting sample records
- Reading data with `SELECT`
- Filtering with `WHERE`
- Sorting with `ORDER BY`
- Summarizing data with `COUNT`, `AVG`, `MIN`, and `MAX`
- Grouping results with `GROUP BY`
- Joining related tables with `JOIN`
- Updating and deleting records safely

## Files

- `sql/employee_management.sql` — creates the database, tables, sample data, and example queries
- `docs/sample-reports.md` — explains example business questions and expected query outputs

## How to run

1. Install MySQL Server and open MySQL Workbench, or use another MySQL 8-compatible SQL client.
2. Open `sql/employee_management.sql`.
3. Execute the script from top to bottom.
4. Review the example `SELECT` queries near the end of the script.

The script creates a database named `employee_management`. It includes `CREATE DATABASE IF NOT EXISTS` and clears/recreates the two project tables when run, so do not run it against a database containing information you need to keep.

## Example business questions

1. Which employees work in the IT department?
2. Which employees earn more than 50,000?
3. What is the average salary in each department?
4. How many employees are in each department?
5. Which employees were hired after January 1, 2023?

## Important note

The employee names and records are fictional sample data created for learning. This is a practice portfolio project, not a system used by a real company.

## Future improvements

- Add attendance and leave tables
- Add employee job titles and managers
- Create views for commonly used reports
- Practice stored procedures and indexes
