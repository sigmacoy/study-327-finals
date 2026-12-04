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


-- 1. [Subquery & CTE]
-- Show the name, department, and salary of the employee(s) who earn the highest salary in the company.

-- Subq
SELECT name, department, salary FROM employees
WHERE salary = (
  SELECT MAX(salary) from employees
);

-- CTE
WITH MaxSalary AS (
  SELECT MAX(salary) as sal from employees
)
SELECT name, department, salary FROM employees e1, MaxSalary e2
WHERE e1.salary = e2.sal;


-- 2. [Subquery & CTE]
-- Show the name, department, and salary of employees who earn less than the company-wide average salary.

-- Subq
Select name, department, salary FROM employees e1
WHERE e1.salary < (
  SELECT avg(salary) FROM employees e2
);

-- CTE
WITH CompAvg as (
  SELECT AVG(salary) as sal FROM employees
)
SELECT name, department, salary FROm employees e1, CompAvg e2
WHERE e1.salary < e2.sal;

-- 3. [Correlated Subquery & CTE]
-- Show the name, department, and salary of the highest-paid employee(s) in each department.

-- Subq
SELECT e1.name, e1.department, e1.salary FROM employees e1
WHERE e1.salary = (
  SELECT max(salary) FROM employees e2
  WHERE e1.department = e2.department
);


-- CTE
WITH MaxPerDepartment AS (
  SELECT max(salary) as sal, department FROM employees
  GROUP BY department
)
SELECT e1.name, e1.department, e1.salary FROM employees e1, MaxPerDepartment e2
WHERE e1.department = e2.department AND e1.salary = e2.sal;

-- 4. [Window Function]
-- Rank all employees by salary from highest to lowest across the company.
-- Show name, department, salary, along with both RANK() and DENSE_RANK().
SELECT name, department, salary, 
  RANK() OVER (ORDER BY salary DESC) AS rank_num,
  DENSE_RANK() OVER (ORDER BY salary DESC) AS dense_rank_num
FROM employees;


-- 5. [Window Function]
-- Show each employee's name, department, salary, and their own department's average salary on every row.
-- Use AVG() OVER (PARTITION BY ...).



-- 6. [CTE + Window Function]
-- Find the top 2 highest-paid employees in each department (show name, department, salary).
-- Use a window function (ROW_NUMBER() or DENSE_RANK()) inside a CTE.


-- CTE
WITH RankedEmployees AS (
  SELECT e1.name, e1.department, e1.salary,
    (
      -- Correlated subquery: COUNT how many people in e2 
      -- have the same department but a HIGHER salary than e1
      SELECT COUNT(*) FROM employees e2
      WHERE e2.department = e1.department
        AND e2.salary > e1.salary
    ) AS higher_paid_count
  FROM employees e1
)
SELECT name, department, salary FROM RankedEmployees
WHERE higher_paid_count < 2;


-- Window Function inside CTE (CTE is required for this function)
WITH RankedEmployees AS (
    SELECT 
        name, department, salary,
        ROW_NUMBER() OVER (PARTITION BY department ORDER BY salary DESC) AS row_number_rank
    FROM employees
)
SELECT name, department, salary
FROM RankedEmployees
WHERE row_number_rank <= 2;