# Module 3 – LLM-Assisted SQL & Query Profiling

## Project Overview

This module explores SQL query profiling, database indexing, query performance, and SQL injection prevention using SQLite and Python.

## Database

The database is `warehouse.db`.

It contains four tables:

- `customer`
- `product`
- `orders`
- `order_line`

The database includes 2,000 customers, 500 products, 60,000 orders, and 240,000 order lines.

## Task 1 – Query Profiling

A SQL query was created to calculate the number of distinct customers and total revenue for each city in 2025.

The query joins four tables and groups the results by city.

Results:

| City | Customers | Revenue |
|---|---:|---:|
| Bielefeld | 500 | 11,242,176 |
| Gütersloh | 500 | 8,422,344 |
| Münster | 500 | 5,493,504 |
| Paderborn | 500 | 2,815,656 |

The `EXPLAIN QUERY PLAN` command was used to inspect how SQLite executes the query.

## Task 2 – Index Performance

Three indexes were created:

- `ix_orders_ordered_on`
- `ix_orderline_order`
- `ix_orderline_product`

After indexing, SQLite used the date index to search orders and the order-line index to find matching order lines.

The query returned the same results as Task 1.

## Task 3 – SQL Injection Demo

A Python script demonstrated the difference between unsafe SQL string concatenation and safe parameterized queries.

Results:

- Unsafe query: 2,000 rows returned.
- Safe parameterized query: 0 rows returned.

This demonstrates how parameterized queries help prevent SQL injection.

## Tools and Technologies

- SQLite
- SQL
- Python
- Visual Studio Code
- PowerShell

## Conclusion

This module demonstrates SQL query profiling, the use of indexes to improve database access, and the importance of parameterized queries for database security.