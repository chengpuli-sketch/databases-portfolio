# Module 01 — Introduction to Databases & IoT Telemetry

[← Back to Portfolio Overview](../README.md)

## 🎯 Learning Goals & Proof Links

### 1. Understand How Databases Store IoT Telemetry

- Understand how sensor readings from machines can be stored in a relational database.
- Identify telemetry fields such as timestamps, machine identifiers, temperature, vibration and spindle load.
- Understand how structured data can be organized in SQLite.

**Proof:** [Task 6 — Load Real Telemetry and Query It](./task6-notes.md)

### 2. Generate and Import Telemetry Data

- Generate machine telemetry using Python.
- Export readings into a CSV file.
- Load CSV data into SQLite using Python's `csv` and `sqlite3` modules.
- Use parameterized SQL and `executemany()` to insert records.

**Proof:** [Telemetry Generator](./generate_telemetry.py) · [Telemetry Import Script](./ingest_telemetry.py)

### 3. Query and Analyze Machine Readings

- Count readings for each machine.
- Identify peak vibration values.
- Find readings exceeding the vibration alarm threshold of 2.0 mm/s.
- Use SQL aggregation functions such as `COUNT()` and `MAX()`.

**Proof:** [Task 6 — Telemetry Query Results](./task6-notes.md)

### 4. Explore the SQLite Command-Line Shell

- Use SQLite dot-commands to inspect database structures.
- Understand how `.schema` displays table definitions.
- Export database definitions and sample data using SQL dump commands.

**Proof:** [Task 4 — SQLite Shell Tour](./task4-notes.md)

### 5. Profile SQL Queries

- Use `EXPLAIN QUERY PLAN` to inspect query execution.
- Understand table scans and temporary B-tree operations.
- Recognize that indexes should be tested rather than assumed to improve every query.

**Proof:** [Task 7 — SQL Profiling](./task7-notes.md)

### 6. Browse and Export Data with Datasette

- Browse a local SQLite database using Datasette.
- Filter telemetry readings by machine.
- Export filtered records as CSV.
- Verify the exported file and its contents.

**Proof:** [Task 8 — Publish Data with Datasette](./task8-notes.md)

### 7. Reflect on Database Learning and Workflow

- Reflect on how databases support IoT data storage and analysis.
- Identify challenges in learning Python, SQL and database tools.
- Explain the importance of testing queries and keeping local database files separate from GitHub-shared files.

**Proof:** [Module 01 Reflection](./Reflections/ref01.md)

## 📦 Artifacts & Stretchers

### Core Scripts

- [Telemetry Generator](./generate_telemetry.py)
- [Telemetry Import Script](./ingest_telemetry.py)

### Task Documentation

- [Task 4 — SQLite Shell Tour](./task4-notes.md)
- [Task 6 — Load Real Telemetry and Query It](./task6-notes.md)
- [Task 7 — SQL Profiling](./task7-notes.md)
- [Task 8 — Publish Data with Datasette](./task8-notes.md)

### Data and Evidence

- [Telemetry CSV](./telemetry.csv)
- [cnc-02 Filtered CSV Export](./cnc-02-readings.csv)
- [Module 01 Reflection](./Reflections/ref01.md)

*Note: Keep local database files such as `telemetry.db` and temporary tour databases out of GitHub unless they are explicitly required as submission evidence.*

## 📊 Key Results

### Telemetry Dataset

| Measurement | Result |
|---|---:|
| Machines | 3 |
| Readings per machine | 57,600 |
| Total readings | 172,800 |
| Sampling interval | 3 seconds |
| Data duration | 2 days |

### Peak Vibration

| Machine | Peak Vibration |
|---|---:|
| cnc-01 | 2.398 mm/s |
| cnc-02 | 3.168 mm/s |
| cnc-03 | 2.550 mm/s |

The vibration alarm threshold was 2.0 mm/s. A total of 11,714 readings exceeded this threshold.

### SQL Profiling

The time-filtered query returned 9,600 readings for each machine between 08:00 and 12:00 across the two days.

The query plan showed:

- `SCAN readings`
- `USE TEMP B-TREE FOR GROUP BY`
- `USE TEMP B-TREE FOR ORDER BY`

This demonstrated how SQLite executes filtering, grouping and sorting operations.

### Datasette Export

The filtered `cnc-02` CSV export was verified:

- 100 data rows
- All rows belong to `cnc-02`
- Includes timestamp, temperature, vibration and spindle-load fields

## 💡 Key Takeaways

- SQLite provides a practical way to store and query machine telemetry.
- Python can automate telemetry generation and database ingestion.
- SQL aggregation helps identify unusual machine readings.
- `EXPLAIN QUERY PLAN` helps explain how SQLite executes queries.
- Datasette makes local database records easier to browse and export.
- Local database files should be managed carefully when publishing a GitHub portfolio.

## 🔗 Related Modules

- [Module 02 — Data Contracts & Reading Legacy Schemas](../Module02/README.md)
- [Module 03 — LLM-Assisted SQL and Query Profiling](../Module03/README.md)
- [Module 04 — Data Integrity, Constraints & Edge Triggers](../Module04/README.md)
- [Module 05 — Normalization vs. Denormalization](../Module05/README.md)
- [Module 06a — Analytical Engine](../Module06a/README.md)
- [Module 06b — Polyglot Persistence & the Decision](../Module06b/README.md)