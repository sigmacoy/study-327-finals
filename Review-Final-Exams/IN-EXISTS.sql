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


--

-- 1: When they return the SAME result
-- Question: Show employees who work in a department that has at least one person earning more than $90,000.

-- IN
SELECT name, department, salary
FROM employees
WHERE department IN (
    SELECT department FROM employees
    WHERE salary > 90000
);

-- EXISTS
SELECT e1.name, e1.department, e1.salary
FROM employees e1
WHERE EXISTS (
    SELECT 1 FROM employees e2
    WHERE e2.department = e1.department
      AND e2.salary > 90000
);

-- 2: The Key Difference — NULLs
-- The biggest practical difference is how they handle NULL values.

-- Using IN with a NULL in the subquery:
SELECT name
FROM employees
WHERE department IN (
    SELECT department FROM employees
    WHERE salary > 90000
    UNION
    SELECT NULL  -- simulate a NULL in the list
);
-- This returns zero rows. Why? IN is essentially a series of = comparisons. department = NULL evaluates to UNKNOWN (not TRUE), so no row matches.

-- Using EXISTS with the same NULL:
SELECT e1.name
FROM employees e1
WHERE EXISTS (
    SELECT 1 FROM employees e2
    WHERE e2.department = e1.department
      AND e2.salary > 90000
);
-- This returns Alice, Bob, Carol. EXISTS only checks whether the subquery returns any row — it doesn't care about NULLs in the comparison, so it's not tripped up.

-- ------------------------------------------------

/*

`IN` compares a column value against a set of values. It accepts either a static list like (1, 2, 3) or a subquery, and it works by evaluating the subquery once and comparing each outer row against the resulting set. `IN` is best suited for small, static lists or small subquery results. However, it can produce unexpected empty results when negated (as in `NOT IN`) if a NULL is present in the list.

`EXISTS`, on the other hand, tests for the presence of any matching row and accepts only a subquery. It short-circuits, stopping the scan as soon as the first matching row is found. `EXISTS` evaluates strictly to TRUE or FALSE and handles NULL values safely, making it a better choice for large datasets and correlated subqueries where you only need to know whether a related row exists.

*/