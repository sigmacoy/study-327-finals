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




-- 2. Show each employee's name, hire_date, salary, and the salary of the employee who was hired immediately before them across the company.




-- 3. Show each employee's name, department, salary, and the salary of the next person hired after them within the same department.




-- 4. Show each employee's name, department, salary, and the total headcount of their department on every row.




-- 5. Show each employee's name, department, salary, and what percentage of their department's total salary they earn.

