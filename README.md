# Employee Management System (SQL)

A beginner-friendly relational database project built with MySQL. This project demonstrates how an organization can store employee and department information and answer common business questions using SQL.

## Project Overview

This project creates a database with two related tables:

- **departments:** Stores department names and locations.
- **employees:** Stores employee details, salaries, hire dates, and department assignments.

The `employees.department_id` column connects each employee to a department.

## What This Project Demonstrates

- Creating databases and tables
- Using primary keys and foreign keys
- Inserting sample records
- Retrieving data with SELECT
- Filtering data with WHERE
- Sorting data with ORDER BY
- Joining tables with JOIN
- Grouping data with GROUP BY
- Using COUNT(), AVG(), MIN(), and MAX()
- Understanding basic UPDATE and DELETE commands

## Project Files

- `employee_management.sql` — Creates the database, tables, sample records, and SQL queries.
- `sample-reports.md` — Explains business questions and the SQL concepts used to answer them.

## Tools Used

- MySQL 8+
- MySQL Workbench
- SQL
- GitHub

## How to Run This Project

1. Install MySQL Server and open MySQL Workbench.
2. Open the `employee_management.sql` file.
3. Review the SQL script.
4. Execute the script from top to bottom in a suitable test environment.
5. Review the example queries and their results.

**Important:** The script drops and recreates the project tables. Do not run it in a database containing information you want to keep.

## Example Business Questions

- Which employees work in the IT department?
- Which employees earn more than 50,000?
- What is the average salary in each department?
- How many employees work in each department?
- Which employees were hired after January 1, 2023?

## Sample Data

All employee names and records in this project are fictional and are used for learning purposes only.

## Future Improvements

- Add employee attendance records.
- Add employee job titles and manager information.
- Create SQL views for regular reports.
- Learn stored procedures and indexes.
- ## Project Screenshot

The following screenshot shows the Employee Management System running successfully in MySQL Workbench.

![Employee Query Results](Screenshot%202026-12-29%20131127.png)

## Project Status

- Database successfully created.
- Employee and department tables created.
- Sample employee records inserted.
- SQL queries executed successfully.
- Project tested using MySQL Workbench.
