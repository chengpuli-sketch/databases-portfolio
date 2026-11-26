# Task 7 - SQL Profiling

## SQL Query

```sql
SELECT
    machine,
    COUNT(*) AS reading_count
FROM readings
WHERE time(ts) >= '08:00:00'
  AND time(ts) < '12:00:00'
GROUP BY machine
ORDER BY reading_count DESC;
```

## Query Results

The query returned the following results:

| Machine | Reading Count |
|---|---:|
| cnc-03 | 9600 |
| cnc-02 | 9600 |
| cnc-01 | 9600 |

Each machine has 9,600 readings between 08:00 and 12:00 across the two days of telemetry data.

The query filters readings by time, groups the records by machine, counts the readings for each machine, and sorts the results in descending order of reading count.

## EXPLAIN QUERY PLAN

The actual SQLite query plan was:

```text
QUERY PLAN
|--SCAN readings
|--USE TEMP B-TREE FOR GROUP BY
`--USE TEMP B-TREE FOR ORDER BY
```

### Interpretation

- `SCAN readings`: SQLite scans the readings table to evaluate the time filter.
- `USE TEMP B-TREE FOR GROUP BY`: SQLite uses a temporary B-tree structure to group records by machine.
- `USE TEMP B-TREE FOR ORDER BY`: SQLite uses a temporary B-tree structure to sort the aggregated results.

These operations are not errors. They show how SQLite executes the query. An index may help with some filtering operations, but the expression `time(ts)` and the grouping and sorting steps mean that indexing benefits should be measured rather than assumed.

## Conclusion

The query returned 9,600 readings for each machine during the specified time window across two days. The query plan showed a table scan and temporary B-tree operations for grouping and sorting. This exercise demonstrates how `EXPLAIN QUERY PLAN` can help us understand SQLite query execution.

