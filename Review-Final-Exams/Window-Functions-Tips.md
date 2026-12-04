```sql
function_name(expression) OVER (
    [PARTITION BY col1, col2, ...]
    [ORDER BY col3 [ASC|DESC], ...]
    [ROWS | RANGE BETWEEN frame_start AND frame_end]
)
```


- PARTITION BY = GROUP BY (without collapsing rows): Splits data into separate buckets so the function resets for each group, while keeping every individual row.

- ORDER BY = Sort: Arranges the rows inside each partition so the function knows the sequence (needed for rankings, LAG/LEAD, and running totals).




```sql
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
```