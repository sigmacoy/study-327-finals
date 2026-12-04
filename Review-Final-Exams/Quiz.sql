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

-- 1. Name, dept, salary of employees who earn more than the company wide average salary. Both subquery and CTE 69500.0000

-- subq 
SELECT name, department, salary FROM employees
WHERE salary > (
    SELECT AVG(salary) FROM employees
);

-- CTE 
WITH CompAvg AS (
    SELECT AVG(salary) AS avg_salary
    FROM employees
)
SELECT e.name, e.department, e.salary FROM employees e, CompAvg c
WHERE e.salary > c.avg_salary;

-- ------------------------------------------------------------------------------------------
-- 2. Name, dept, salary of employees who earn more than their own department's average salary. Both subquery and CTE.

-- Subq
SELECT name, department, salary FROM employees e1
WHERE salary > (
    SELECT AVG(salary) FROM employees e2
    WHERE e1.department = e2.department
);

-- CTE
WITH DeptAvg AS (
    SELECT department, AVG(salary) AS dept_avg_salary
    FROM employees
    GROUP BY department
)
SELECT DISTINCT e.name, e.department, e.salary
FROM employees e, DeptAvg d
WHERE e.salary > d.dept_avg_salary AND e.department = d.department;
-- DISTINCT here is unnecessary because and would hide two employees with identical name, department, and salary.

-- ------------------------------------------------------------------------------------------
-- 3. Department(s) with above average salary than the company's average,
-- together with the names who work in the department. CTE only.

-- CTE
WITH CompAvg AS (
    SELECT AVG(salary) AS avg_salary
    FROM employees
),
DeptAvg AS (
    SELECT department, AVG(salary) AS dept_avg_salary
    FROM employees
    GROUP BY department
)
SELECT e1.name, e1.department FROM employees e1, CompAvg e2, DeptAvg e3
WHERE e3.dept_avg_salary > e2.avg_salary
    AND e1.department = e3.department;