# Module 04 — Data Integrity, Constraints & Edge Triggers

[← Back to Portfolio Overview](../README.md) | [Previous: Module 03](../Module03/README.md) | [Next: Module 05](../Module05/README.md)

## 🎯 Learning Goals & Proof Links

By completing this module, I learned how to enforce data integrity in SQLite, ingest sensor data reliably, implement database triggers, and control read-only access to database information.

### 1. Enforce data integrity using database constraints

Understand how SQLite uses `NOT NULL`, `UNIQUE`, `CHECK`, `PRIMARY KEY`, `FOREIGN KEY`, and `STRICT` tables to protect data.

**Proof Links:**
- [Task 1 — Data Integrity Notes](./task1-notes.md)
- [Task 1 — SQL Constraint Tests](./task1.sql)
- [Database Setup](./setup.sql)

### 2. Implement reliable data ingestion using UPSERT

Use Python CSV processing, parameterized SQL, `executemany()`, and `ON CONFLICT DO UPDATE` to prevent duplicate sensor readings.

**Proof Links:**
- [Task 2 — UPSERT Notes](./task2-notes.md)
- [Task 2 — SQL UPSERT Script](./task2.sql)
- [Python CSV Ingestion Script](./ingest.py)
- [Sensor Readings CSV](./readings.csv)

**Measured result:**
- CSV records imported: 4
- Total readings after first import: 5
- Total readings after repeated import: 5

### 3. Implement triggers and audit logging

Create automatic database actions to detect high vibration readings and record changes to existing sensor readings.

**Proof Links:**
- [Task 3 — Trigger and Audit Notes](./task3-notes.md)
- [Task 3 — SQL Trigger Implementation](./task3.sql)
- [Reflection — Module 04](./Reflections/ref04.md)

**Measured result:**
- A vibration reading of 2.7 mm/s automatically generated an alarm.
- Updating the reading from 2.7 to 1.4 recorded the old and new values in the audit table.

### 4. Understand database views and read-only access

Create a summarized machine health view and test how SQLite prevents modifications through read-only connections.

**Proof Links:**
- [Task 4 — Access Control Notes](./task4-notes.md)
- [Task 4 — SQL View Implementation](./task4.sql)
- [SQLite Edge Database](./edge.db)

**Measured result:**
- SELECT query successfully returned 6 readings.
- DELETE operation was rejected with `attempt to write a readonly database`.

### 5. Compare SQLite trigger execution timing

Understand the differences between `BEFORE INSERT`, `AFTER INSERT`, and `INSTEAD OF INSERT` triggers.

**Proof Links:**
- [Task 5 — Trigger Timing Notes](./task5-notes.md)
- [Task 5 — SQL Trigger Experiments](./task5.sql)

**Measured result:**
- BEFORE and AFTER triggers both logged the inserted value of 25.5.
- INSTEAD OF INSERT transformed an incoming value of 10.0 into 20.0 in the underlying table.

---

## 📦 Artifacts & Stretchers

### Core SQL Scripts

- [setup.sql — Database Schema](./setup.sql)
- [task1.sql — Data Integrity Constraints](./task1.sql)
- [task2.sql — UPSERT and Conflict Handling](./task2.sql)
- [task3.sql — Triggers and Audit Logging](./task3.sql)
- [task4.sql — Views and Access Control](./task4.sql)
- [task5.sql — Trigger Timing Experiments](./task5.sql)

### Python & CSV Ingestion

- [ingest.py — Python Batch Ingestion](./ingest.py)
- [readings.csv — Sensor Reading Data](./readings.csv)

### Documentation & Reflection

- [Task 1 Notes](./task1-notes.md)
- [Task 2 Notes](./task2-notes.md)
- [Task 3 Notes](./task3-notes.md)
- [Task 4 Notes](./task4-notes.md)
- [Task 5 Notes](./task5-notes.md)
- [Module 04 Reflection](./Reflections/ref04.md)

### Database

- [edge.db — SQLite Edge Database](./edge.db)

---

## 📊 Key Results

| Experiment | Result |
|---|---|
| CHECK constraint | Rejected value 9000 |
| STRICT table | Rejected text `'hot'` in REAL column |
| FOREIGN KEY | Rejected non-existent sensor ID 99 |
| UNIQUE constraint | Rejected duplicate machine and metric |
| UPSERT | Repeated CSV import did not increase reading count |
| Vibration trigger | Created alarm for 2.7 mm/s |
| Audit trigger | Recorded old value 2.7 and new value 1.4 |
| Read-only connection | Allowed SELECT and rejected DELETE |
| INSTEAD OF INSERT | Transformed 10.0 into 20.0 |

---

## 💡 Key Takeaways

- Data integrity should be enforced at database level, not only in application code.
- `STRICT` tables and constraints help prevent invalid data from entering the database.
- UPSERT and unique indexes make repeated data ingestion safer.
- Python's `executemany()` supports efficient batch insertion.
- Triggers can automatically enforce business rules and maintain audit trails.
- Views provide controlled and summarized access to database information.
- SQLite read-only connections and file permissions provide basic access control.
- Different trigger timings serve different purposes: BEFORE for pre-insert actions, AFTER for post-insert actions, and INSTEAD OF for view operations.

---

## 🔗 Related Modules

- [Module 02 — Data Contracts & Reading Legacy Schemas](../Module02/README.md)
- [Module 03 — LLM-Assisted SQL and Query Profiling](../Module03/README.md)
- [Module 05 — Normalization vs. Denormalization](../Module05/README.md)
- [Module 06a — Analytical Engine](../Module06a/README.md)
- [Module 06b — Polyglot Persistence & the Decision](../Module06b/README.md)