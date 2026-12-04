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
SELECT name, department, hire_date FROM employees 
WHERE hire_date < (
  SELECT MIN(hire_date) FROM employees 
  WHERE department = 'Engineering'
);

-- 2. [Subquery & CTE]
-- Show the name, department, and salary of employees who work in a department with more than 2 employees.

-- Subq
SELECT name, department, salary FROM employees 
WHERE department IN (
  SELECT department FROM employees
  GROUP BY department
  HAVING COUNT(*) > 2 
);

-- EXTRA: (using with "IN" problem)
-- Show the name, department, and salary of employees who work in a department 
-- where at least one employee earns more than $90,000.
SELECT name, department, salary FROM employees
WHERE department IN (
    -- Subquery: Find the departments that have at least one salary > 90000
    SELECT department FROM employees
    WHERE salary > 90000
);

-- CTE
WITH DeptMoreThanTwoEmp AS (
  SELECT department FROM employees
  GROUP BY department
  HAVING COUNT(*) > 2
)
SELECT name, e1.department, salary FROM employees e1, DeptMoreThanTwoEmp e2
WHERE e2.department = e1.department;

-- 3. [CTE]
-- Show each employee's name, department, salary, and the difference between their salary and the company-wide average salary.
WITH CompAvg AS (
  SELECT AVG(salary) as sal FROM employees
)
SELECT name, department, salary, ABS(e1.salary - e2.sal) as difference_salary FROM employees e1, CompAvg e2


-- 4. [Window Function]
-- Assign a unique row number to each employee within their department ordered by hire_date (earliest first).
-- Show name, department, hire_date, and the row number using ROW_NUMBER().
SELECT name, department, hire_date,
  ROW_NUMBER() OVER (PARTITION BY department ORDER BY hire_date ASC) AS row_num
FROM employees;

-- 5. [Window Function]
-- Show each employee's name, department, salary, and a running total of salaries ordered by id.
-- Use SUM() OVER (ORDER BY ...).
SELECT name, department, salary,
  SUM(salary) OVER (ORDER BY id) AS running_total
FROM employees;

-- 6. [Window Function]
-- Show each employee's name, department, salary, and the difference between their department's highest salary and their own salary.
-- Use MAX() OVER (PARTITION BY ...).
SELECT name, department, salary,
  MAX(salary) OVER (PARTITION BY department) - salary AS diff_from_dept_max
FROM employees;