## Ranking Functions
1. RANK() — Assigns a rank, skipping numbers after ties (e.g., 1, 1, 3).

2. DENSE_RANK() — Assigns a rank without skipping numbers after ties (e.g., 1, 1, 2).

3. ROW_NUMBER() — Assigns a unique sequential integer to every row (e.g., 1, 2, 3), even if there are ties.

```sql
DENSE_RANK() gives tied rows the same number and continues sequentially with no gaps (1, 2, 2, 3).

ROW_NUMBER() ignores ties and assigns a strictly unique sequential number (1, 2, 3, 4).
```

4. NTILE(n) — Divides rows into n roughly equal buckets and assigns a bucket number to each row.

## Offset / Value Functions
1. LAG(column, offset) — Accesses data from a previous row in the result set.

2. LEAD(column, offset) — Accesses data from a following row in the result set.

3. FIRST_VALUE(column) — Returns the first value in the window frame.

4. LAST_VALUE(column) — Returns the last value in the window frame.

5. NTH_VALUE(column, n) — Returns the nth value in the window frame.

## Aggregate Window Functions
(These can also be used as regular aggregates with GROUP BY, but as window functions they calculate across a frame without collapsing rows.)

1. SUM()

2. AVG()

3. COUNT()

4. MIN()

5. MAX()

## Statistical / Distribution Functions
1. CUME_DIST() — Returns the cumulative distribution of a value within a partition.

2. PERCENT_RANK() — Returns the relative rank of a row as a percentage (0 to 1).

3. PERCENTILE_CONT() — Returns an interpolated value at a given percentile.

4. PERCENTILE_DISC() — Returns the first value at or above a given percentile.

5. STDDEV() — Standard deviation across the window frame.

6. VARIANCE() — Variance across the window frame.