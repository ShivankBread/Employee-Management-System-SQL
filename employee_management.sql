-- Employee Management System Database
-- Author: Shivank Yadav

CREATE DATABASE EmployeeManagement;

USE EmployeeManagement;

-- Departments table

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL
);

-- Employees table

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Age INT,
    Gender VARCHAR(10),
    Salary DECIMAL(10, 2),
    DepartmentID INT,
    FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
);

-- Projects table

CREATE TABLE Projects (
    ProjectID INT PRIMARY KEY,
    ProjectName VARCHAR(100) NOT NULL,
    Budget DECIMAL(12, 2)
);

-- Junction table connecting employees and projects

CREATE TABLE EmployeeProjects (
    EmployeeID INT,
    ProjectID INT,
    PRIMARY KEY (EmployeeID, ProjectID),
    FOREIGN KEY (EmployeeID)
        REFERENCES Employees(EmployeeID),
    FOREIGN KEY (ProjectID)
        REFERENCES Projects(ProjectID)
);

-- Insert department records

INSERT INTO Departments (
    DepartmentID,
    DepartmentName
)
VALUES
    (1, 'Software Development'),
    (2, 'Human Resources'),
    (3, 'Marketing'),
    (4, 'Finance');

-- Insert employee records

INSERT INTO Employees (
    EmployeeID,
    FirstName,
    LastName,
    Age,
    Gender,
    Salary,
    DepartmentID
)
VALUES
    (101, 'John', 'Smith', 24, 'Male', 55000.00, 1),
    (102, 'Emma', 'Wilson', 27, 'Female', 62000.00, 1),
    (103, 'Liam', 'Brown', 29, 'Male', 58000.00, 2),
    (104, 'Sophia', 'Taylor', 25, 'Female', 61000.00, 3),
    (105, 'Noah', 'Davis', 30, 'Male', 72000.00, 4),
    (106, 'Olivia', 'Miller', 26, 'Female', 64000.00, 1),
    (107, 'James', 'Anderson', 28, 'Male', 69000.00, 3),
    (108, 'Ava', 'Thomas', 24, 'Female', 54000.00, 2);

-- Insert project records

INSERT INTO Projects (
    ProjectID,
    ProjectName,
    Budget
)
VALUES
    (1, 'Payroll System', 500000.00),
    (2, 'HR Portal', 250000.00),
    (3, 'CRM System', 700000.00),
    (4, 'Marketing Dashboard', 350000.00);

-- Assign employees to projects

INSERT INTO EmployeeProjects (
    EmployeeID,
    ProjectID
)
VALUES
    (101, 1),
    (102, 1),
    (103, 2),
    (104, 4),
    (105, 3),
    (106, 3),
    (107, 4),
    (108, 2);

-- Display all employees

SELECT *
FROM Employees;

-- Display employees earning more than 60000

SELECT
    FirstName,
    LastName,
    Salary
FROM Employees
WHERE Salary > 60000;

-- Display employee names with their departments

SELECT
    E.EmployeeID,
    E.FirstName,
    E.LastName,
    D.DepartmentName
FROM Employees AS E
INNER JOIN Departments AS D
    ON E.DepartmentID = D.DepartmentID;

-- Display employees and their assigned projects

SELECT
    E.FirstName,
    E.LastName,
    P.ProjectName
FROM EmployeeProjects AS EP
INNER JOIN Employees AS E
    ON EP.EmployeeID = E.EmployeeID
INNER JOIN Projects AS P
    ON EP.ProjectID = P.ProjectID;

-- Count employees in each department

SELECT
    D.DepartmentName,
    COUNT(E.EmployeeID) AS TotalEmployees
FROM Departments AS D
LEFT JOIN Employees AS E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName;

-- Calculate average salary by department

SELECT
    D.DepartmentName,
    ROUND(AVG(E.Salary), 2) AS AverageSalary
FROM Departments AS D
INNER JOIN Employees AS E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName;

-- Display total salary expense by department

SELECT
    D.DepartmentName,
    SUM(E.Salary) AS TotalSalaryExpense
FROM Departments AS D
INNER JOIN Employees AS E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName
ORDER BY TotalSalaryExpense DESC;

-- Display the highest, lowest, and average salary

SELECT
    MAX(Salary) AS HighestSalary,
    MIN(Salary) AS LowestSalary,
    ROUND(AVG(Salary), 2) AS AverageSalary
FROM Employees;

-- Find the highest-paid employee

SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary
FROM Employees
WHERE Salary = (
    SELECT MAX(Salary)
    FROM Employees
);

-- Display projects ordered by budget

SELECT
    ProjectName,
    Budget
FROM Projects
ORDER BY Budget DESC;

-- Create a view containing employee and department details

CREATE VIEW EmployeeDetails AS
SELECT
    E.EmployeeID,
    E.FirstName,
    E.LastName,
    E.Age,
    E.Gender,
    E.Salary,
    D.DepartmentName
FROM Employees AS E
INNER JOIN Departments AS D
    ON E.DepartmentID = D.DepartmentID;

-- Display the view

SELECT *
FROM EmployeeDetails;

-- Increase salaries of software development employees by 5000

UPDATE Employees
SET Salary = Salary + 5000
WHERE DepartmentID = 1;

-- Display updated software development salaries

SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary
FROM Employees
WHERE DepartmentID = 1;

-- Delete an employee-project assignment

DELETE FROM EmployeeProjects
WHERE EmployeeID = 108
  AND ProjectID = 2;

-- Delete an employee record

DELETE FROM Employees
WHERE EmployeeID = 108;

-- Final employee list

SELECT *
FROM Employees
ORDER BY EmployeeID;
