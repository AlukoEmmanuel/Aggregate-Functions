-- Create Departments table
CREATE TABLE Departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL
);

-- Create Employees table
CREATE TABLE Employees (
    employee_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    salary REAL,
    department_id INTEGER REFERENCES Departments(department_id)
);

-- Insert departments
INSERT INTO Departments (department_id, department_name) VALUES
(1, 'HR'),
(2, 'Engineering'),
(3, 'Sales'),
(4, 'Marketing');

-- Insert employees
INSERT INTO Employees (employee_id, name, salary, department_id) VALUES
(101, 'Alice Johnson', 55000, 1),
(102, 'Bob Smith', 72000, 2),
(103, 'Carol Davis', 61000, 2),
(104, 'David Lee', 48000, 3),
(105, 'Eva Brown', 53000, 3),
(106, 'Frank Miller', 67000, 2),
(107, 'Grace Wilson', 50000, 4),
(108, 'Henry Moore', 59000, 1);

SELECT SUM(salary) AS total_salary_expense FROM Employees;SELECT COUNT(department_id) AS number_of_departments FROM Departments;
SELECT COUNT(*) AS number_of_departments FROM Departments;  
-- Find the average salary of employees
SELECT AVG(salary) AS average_salary FROM Employees;
-- Find the lowest salary among employees
SELECT MIN(salary) AS lowest_salary FROM Employees;
-- Find the highest salary among employees
SELECT MAX(salary) AS highest_salary FROM Employees;

-- All Aggregates in One Query
SELECT 
    SUM(salary) AS total_salary,
    AVG(salary) AS average_salary,
    MIN(salary) AS min_salary,
    MAX(salary) AS max_salary,
    COUNT(DISTINCT department_id) AS distinct_departments
FROM Employees;
-- What is the average salary of employees in the Engineering department only?
SELECT AVG(salary) AS average_salary_ENG_DP
FROM Employees
JOIN Departments ON Employees.department_id = Departments.department_id
WHERE Departments.department_name = 'Engineering';
