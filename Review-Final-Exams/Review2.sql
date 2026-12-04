CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    hire_date DATE
);

INSERT INTO employees (id, name, department, salary, hire_date) VALUES
(1, 'Alice', 'Engineering', 95000, '2019-03-15'),
(2, 'Bob', 'Engineering', 85000, '2020-07-01'),
(3, 'Carol', 'Engineering', 85000, '2021-01-10'),
(4, 'David', 'Marketing', 60000, '2018-11-20'),
(5, 'Eva', 'Marketing', 65000, '2020-02-14'),
(6, 'Frank', 'Marketing', 55000, '2022-05-30'),
(7, 'Grace', 'Sales', 70000, '2017-09-05'),
(8, 'Henry', 'Sales', 50000, '2021-08-23'),
(9, 'Irene', 'Sales', 72000, '2019-12-01'),
(10, 'Jack', 'HR', 58000, '2020-10-12');

-- ---------------------------------------------------------------------

-- 1. [Subquery]
-- Show the name, department, and hire_date of employees hired before the earliest hire_date in the 'Engineering' department.


-- 2. [Subquery & CTE]
-- Show the name, department, and salary of employees who work in a department with more than 2 employees.
-- Write both a Subquery version and a CTE version.


-- 3. [CTE]
-- Show each employee's name, department, salary, and the difference between their salary and the company-wide average salary.
-- Use a CTE.


-- 4. [Window Function]
-- Assign a unique row number to each employee within their department ordered by hire_date (earliest first).
-- Show name, department, hire_date, and the row number using ROW_NUMBER().


-- 5. [Window Function]
-- Show each employee's name, department, salary, and a running total of salaries ordered by id.
-- Use SUM() OVER (ORDER BY ...).


-- 6. [Window Function]
-- Show each employee's name, department, salary, and the difference between their department's highest salary and their own salary.
-- Use MAX() OVER (PARTITION BY ...).