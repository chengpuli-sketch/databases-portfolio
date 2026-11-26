### Task 1 – Query Profiling

The SQL query executed successfully and returned four cities.

Each city has 500 distinct customers.

Bielefeld generated the highest revenue (11,242,176), while Paderborn generated the lowest revenue (2,815,656).

The query joins four tables: customer, orders, order_line, and product. It calculates the number of distinct customers and the total revenue for orders placed in 2025.

The results are grouped by city and sorted by revenue in descending order.

### Query Execution Plan Analysis

The EXPLAIN QUERY PLAN output shows that SQLite scans the order_line table first. It then searches the orders, customer, and product tables using their integer primary keys.

SQLite also uses temporary B-trees for GROUP BY, COUNT(DISTINCT), and ORDER BY operations.

The query executed successfully and returned the expected results for all four cities. However, the execution plan shows a full scan of the order_line table, suggesting that indexes may help improve query performance.