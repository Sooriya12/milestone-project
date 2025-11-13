-- 2MARKS
-- 6.Differentiate between DDL and DML commands with examples.

-- DDL Commands that define or alter the schema Like Create,Alter,Drop.
-- DML Commands that is manipulate data in table like Insert,Delete,Update,Select.

-- 7 Write a query to fetch the second highest salary from an employee table.

select MAX(salary) as second_highest
from employees
where salary < (select MAX(salary) from employees);

-- 8 Explain the difference between INNER JOIN and LEFT JOIN with an example.

-- INNER JOIN will give  matching rows in the both table
-- Example: table1 it has employeeid,employeeName,Department And table2 it has employeeid,Salary it will give remove salary and give the table  
-- LEFT JOIN will give the all row on the left table and matched rows from the right table
-- Example: right table it has employeeid,employeeName,Department And left table it has employeeid,Salary it will give employeeid and salary.

-- 9 What is a Trigger in MySQL? Give a use case.

-- Definition: A trigger(Name trigger reference like we trigger some function ) is a set of SQL statements that automatically executes  to certain events on a table (e.g., INSERT, UPDATE, DELETE).
-- Use case: Automatically insert a row into attendance with status 'Present' and today's date whenever a new employee is added 

-- 10 Why is Normalization important? Explain with an example.

-- Normalization reduces redundancy and improves data integrity by organizing tables and relationships ,It has many like 1nf,2nf,3nf,4nf,5nf...
-- Example: Instead of storing department name repeated in every employee row  use normalization we need change only once ,it stores less storage.


create database company1;
use company1;
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

INSERT INTO Department (dept_id, dept_name) VALUES
(1, 'Sales'),
(2, 'IT'),
(3, 'HR'),
(4, 'Finance');

CREATE TABLE Employe (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    salary DECIMAL(10,2),
    hire_date DATE,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

INSERT INTO Employe (emp_id, emp_name, dept_id, salary, hire_date) VALUES
(101, 'John', 1, 50000, '2018-05-12'),
(102, 'Amit', 2, 65000, '2017-03-20'),
(103, 'Sara', 2, 72000, '2019-08-15'),
(104, 'Lina', 3, 48000, '2020-01-10'),
(105, 'Raj', 4, 55000, '2016-09-25'),
(106, 'Emma', 1, 60000, '2015-11-02');

CREATE TABLE Attendance (
    att_id INT PRIMARY KEY,
    emp_id INT,
    att_date DATE,
    status VARCHAR(10),
    FOREIGN KEY (emp_id) REFERENCES Employe(emp_id)
);

INSERT INTO Attendance (att_id, emp_id, att_date, status) VALUES
(1, 101, '2025-09-01', 'Present'),
(2, 102, '2025-09-01', 'Absent'),
(3, 103, '2025-09-01', 'Present'),
(4, 104, '2025-09-01', 'Present'),
(5, 105, '2025-09-01', 'Present'),
(6, 106, '2025-09-01', 'Present');

SELECT * FROM Department;
SELECT * FROM Employe;
SELECT * FROM Attendance;

-- a) Write a DDL command to create the departments table with dept_id as Primary Key and dept_name as NOT NULL.
CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

-- b) Insert two sample records into the departments table (e.g., Sales, IT).
INSERT INTO department (dept_id, dept_name) VALUES
(1, 'Sales'),
(2, 'IT');

-- c) Write a query to display the employee name and department name using a JOIN between employees and departments.
SELECT e.emp_name, d.dept_name
FROM employe e
JOIN department d ON e.dept_id = d.dept_id;

-- d) Write a query to find the highest salary using an aggregate function.
SELECT MAX(salary) AS highest_salary
FROM employe;

-- e) Write a subquery to fetch the employees who earn more than the average salary.
SELECT emp_name, salary
FROM employe
WHERE salary > (SELECT AVG(salary) FROM employe);

-- f) Create a view named emp_salary_view to display emp_name, dept_name, salary.
CREATE VIEW emp_salary_view AS
SELECT e.emp_name, d.dept_name, e.salary
FROM employe e
JOIN department d ON e.dept_id = d.dept_id;

-- g) Write a stored procedure named GetDeptEmployees that accepts a dept_id and returns all employee names in that department.
DELIMITER //

CREATE PROCEDURE GetDeptEmploye(IN p_dept_id INT)
BEGIN
    SELECT emp_name
    FROM employe
    WHERE dept_id = p_dept_id;
END//

DELIMITER ;

CALL GetDeptEmploye(1);

-- h) Write a user-defined function YearWorked(hire_date) that calculates the number of years an employee has worked in the company.
DELIMITER //

CREATE FUNCTION YearWorked(hire_date DATE)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN TIMESTAMPDIFF(YEAR, hire_date, CURDATE());
END//

DELIMITER ;

SELECT emp_name, YearWorked(hire_date) AS years_worked
FROM employe;


-- i) Create a trigger that automatically inserts a record into attendance table with status = 'Present' whenever a new employee is added.
DELIMITER //

CREATE TRIGGER after_employee_insert
AFTER INSERT ON employe
FOR EACH ROW
BEGIN
    INSERT INTO attendance (emp_id, att_date, status)
    VALUES (NEW.emp_id, CURDATE(), 'Present');
END//

DELIMITER ;

-- j) Write a query using string function to display employee names in uppercase.
SELECT UPPER(emp_name) AS emp_name_upper
FROM employe;