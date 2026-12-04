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

-- FIVE MORE BASICS WINDOW FUNCTIONS (MUST KNOW)


-- 1. Show each employee's name, department, salary, and their salary rank within their own department from highest to lowest, without skipping rank numbers when salaries tie.
SELECT name, department, salary,
  DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS salary_rank
FROM employees;



-- 2. Show each employee's name, hire_date, salary, and the salary of the employee who was hired immediately before them across the company.
SELECT name, hire_date, salary,
  LAG(salary) OVER (ORDER BY hire_date) AS prev_hire_salary
FROM employees;



-- 3. Show each employee's name, department, salary, and the salary of the next person hired after them within the same department.
SELECT name, department, salary,
  LEAD(salary) OVER (PARTITION BY department ORDER BY hire_date) AS next_hire_salary
FROM employees;



-- 4. Show each employee's name, department, salary, and the total headcount of their department on every row.
SELECT name, department, salary,
  COUNT(*) OVER (PARTITION BY department) AS dept_headcount
FROM employees;



-- 5. Show each employee's name, department, salary, and what percentage of their department's total salary they earn.
SELECT name, department, salary,
  salary * 100.0 / SUM(salary) OVER (PARTITION BY department) AS pct_of_dept_total
FROM employees;




-- EXTRA:
SELECT 
    name, 
    department, 
    hire_date,
    salary,
    SUM(salary) OVER (
        PARTITION BY department 
        ORDER BY hire_date 
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total_salary
FROM employees
ORDER BY department, hire_date;