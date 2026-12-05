# Module 03 — LLM-Assisted SQL and Query Profiling

[← Back to Portfolio Overview](../README.md) | [Previous: Module 02](../Module02/README.md) | [Next: Module 04](../Module04/README.md)

## 🎯 Learning Goals & Proof Links

By completing this module, I explored SQL query profiling, index optimization, execution plans, and SQL injection prevention using SQLite and Python.

### Reflection

Reflect on query profiling, indexing, SQL injection prevention and future performance improvements.

**Proof:** [Module 03 Reflection](./Reflections/ref03.md)

### 1. Analyze SQL queries and understand execution plans

Understand how multiple tables are joined, how aggregate functions work, and how SQLite executes analytical queries.

**Proof Links:**
- [Task 1 — Query Profiling Notes](./Task1-notes.md)
- [Task 1 — SQL Query and EXPLAIN QUERY PLAN](./task1.sql)
- [Database Setup](./setup.sql)

### 2. Improve query performance using indexes

Create indexes on frequently filtered and joined columns and compare execution plans before and after indexing.

**Proof Links:**
- [Task 2 — Index Performance Notes](./task2-notes.md)
- [Task 2 — Index Creation and Query](./task2.sql)

**Measured result:** The indexed query took approximately 0.680 seconds. SQLite used `ix_orders_ordered_on` and `ix_orderline_order` instead of scanning the entire `order_line` table.

### 3. Understand SQL injection and prevent unsafe queries

Demonstrate how string concatenation can expose database records and how parameterized queries protect against SQL injection.

**Proof Links:**
- [Task 3 — SQL Injection Notes](./task3-notes.md)
- [Task 3 — Python SQL Injection Demo](./task3.py)

**Measured result:**
- Unsafe query: 2,000 customer records returned.
- Safe parameterized query: 0 records returned.

### 4. Work with relational data and analytical queries

Practice joining customer, orders, order_line, and product tables to calculate customer counts and revenue by city.

**Proof Links:**
- [Task 1 — SQL Query](./task1.sql)
- [Task 2 — Optimized SQL Query](./task2.sql)
- [SQLite Warehouse Database](./warehouse.db)

---

## 📦 Artifacts & Stretchers

### Core SQL Scripts

- [setup.sql — Database and Sample Data Setup](./setup.sql)
- [task1.sql — Query Profiling](./task1.sql)
- [task2.sql — Index Performance](./task2.sql)

### Python Script

- [task3.py — SQL Injection Demonstration](./task3.py)

### Documentation

- [Task 1 Notes](./Task1-notes.md)
- [Task 2 Notes](./task2-notes.md)
- [Task 3 Notes](./task3-notes.md)

### Database

- [warehouse.db — SQLite Warehouse Database](./warehouse.db)

---

## 📊 Key Results

### Task 1 — Query Profiling

- Four cities returned by the analytical query.
- Each city had 500 distinct customers.
- Bielefeld generated the highest revenue: **11,242,176**.
- Paderborn generated the lowest revenue: **2,815,656**.
- SQLite initially scanned the `order_line` table and used temporary B-trees for grouping, distinct counting, and sorting.

### Task 2 — Index Performance

Three indexes were created:

| Index | Column |
|---|---|
| `ix_orders_ordered_on` | `orders(ordered_on)` |
| `ix_orderline_order` | `order_line(order_id)` |
| `ix_orderline_product` | `order_line(product_id)` |

- SQLite used the date index to filter orders.
- SQLite used the order-line index to find matching order records.
- Query results remained unchanged after indexing.
- Final SELECT execution time was approximately **0.680 seconds**.
- Temporary B-trees were still used for aggregation and sorting.

### Task 3 — SQL Injection

| Test | Result |
|---|---:|
| Unsafe string-concatenated query | 2,000 rows |
| Safe parameterized query | 0 rows |

The experiment demonstrated why user input should be passed as SQL parameters rather than inserted directly into SQL strings.

---

## 💡 Key Takeaways

- `EXPLAIN QUERY PLAN` helps identify table scans and index usage.
- Indexes can improve filtering and join operations.
- Index creation does not guarantee that every operation becomes faster; grouping and sorting may still require temporary structures.
- Query results should be compared before and after optimization to ensure correctness.
- Parameterized queries are essential for preventing SQL injection.
- Performance optimization should consider both query execution time and the cost of maintaining indexes.

---

## 🔗 Related Modules

- [Module 02 — Data Contracts & Reading Legacy Schemas](../Module02/README.md)
- [Module 03 — LLM-Assisted SQL and Query Profiling](../Module03/README.md)
- [Module 04](../Module04/README.md)
- [Module 05 — Normalization vs. Denormalization](../Module05/README.md)
- [Module 06a — Analytical Engine](../Module06a/README.md)
- [Module 06b — Polyglot Persistence & the Decision](../Module06b/README.md)