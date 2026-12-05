# Module 06a — The Analytical Engine (DuckDB & Parquet)

[← Back to Portfolio Overview](../README.md) | [Module 06a Reflection Log](./Reflections/ref06a.md)

## 🎯 Learning Goals & Proof Links

1. *Move historical data from SQLite into Parquet reproducibly using Python scripts.* — [prepare.py](./prepare.py), [to_parquet.py](./to_parquet.py), and [check_data.py](./check_data.py) (2,000,000 historical rows; total `part_price` = 21,000,000.0).

2. *Compare SQLite and DuckDB using the same analytical queries and report measured performance honestly.* — Benchmark results documented in [decision-memo.md](./decision-memo.md) (five runs, median: dashboard 1,510.84 ms vs. 16.69 ms; monthly aggregation 1,177.01 ms vs. 57.66 ms).

3. *Understand how DuckDB executes analytical queries over Parquet data.* — [decision-memo.md](./decision-memo.md) (EXPLAIN ANALYZE: 2,000,000 rows scanned, 350 grouped output rows, total time 0.0217 seconds).

4. *Identify where DuckDB is not the right engine by measuring operational workloads.* — [decision-memo.md](./decision-memo.md) (1,000 inserts: SQLite 0.96 ms vs. DuckDB 455.64 ms; 1,000 point lookups: SQLite 1.45 ms vs. DuckDB 447.33 ms).

5. *Evaluate Parquet compression and explain how the analytical copy stays reliable and fresh.* — [compress.py](./compress.py) and [decision-memo.md](./decision-memo.md) (ZSTD reduced file size from approximately 2.40 MB to 1.41 MB, saving around 41.25%; refresh validation uses row counts and total `part_price`).

## 📦 Artifacts & Evidence

- **[Decision Memo](./decision-memo.md)** — Architecture recommendation for SQLite, DuckDB, and Parquet, supported by benchmark evidence.
- **[Reflection Log](./Reflections/ref06a.md)** — Learning reflection and conclusions from the module.

### Core Scripts

[prepare.py](./prepare.py) · [to_parquet.py](./to_parquet.py) · [check_data.py](./check_data.py) · [compress.py](./compress.py)

### Related Modules

[← Module 05 — Normalization vs. Denormalization](../Module05/README.md) · [Module 06b — Polyglot Persistence](../Module06b/README.md)

---

**Key takeaway:** SQLite remains the better choice for operational writes and point lookups, while DuckDB with Parquet is better suited to large analytical scans and aggregations. The two engines complement each other rather than replacing one another.