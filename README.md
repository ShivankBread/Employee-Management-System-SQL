# Employee Management System Database

A relational database project created using SQL to manage employees, departments, projects, and project assignments.

## Project Features

- Store employee information
- Manage departments
- Manage company projects
- Assign employees to projects
- Calculate average department salaries
- Find highest and lowest salaries
- Display employee and department details using JOIN operations
- Create SQL views
- Perform update and delete operations

## Database Tables

### Departments

Stores department information.

- DepartmentID
- DepartmentName

### Employees

Stores employee details.

- EmployeeID
- FirstName
- LastName
- Age
- Gender
- Salary
- DepartmentID

### Projects

Stores project information.

- ProjectID
- ProjectName
- Budget

### EmployeeProjects

Connects employees with projects.

- EmployeeID
- ProjectID

## SQL Concepts Used

- CREATE DATABASE
- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY
- INSERT
- SELECT
- WHERE
- INNER JOIN
- LEFT JOIN
- GROUP BY
- ORDER BY
- Aggregate functions
- Subqueries
- UPDATE
- DELETE
- CREATE VIEW

## How to Run

1. Open MySQL Workbench or another SQL environment.
2. Open the `employee_management.sql` file.
3. Run the complete SQL script.
4. The database, tables, sample records, and queries will be created automatically.

## Author

Shivank Yadav
