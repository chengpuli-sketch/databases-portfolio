# Module 05 — Normalization vs. Denormalization Benchmarking Studio

[← Back to Portfolio Overview](../README.md)

## 🎯 Learning Goals & Proof Links

### 1. Identify Functional Dependencies and Candidate Keys

- Identify functional dependencies between job, machine, part, site, technician and part price.
- Explain why `(job_id, part_no)` is the candidate key for the original flat relation.
- Distinguish business-domain assumptions from facts that can be proven by sample data.

**Proof:** [Normalization Notes — Round 1](./normalization-notes.md)

### 2. Explain Update, Insert and Delete Anomalies

- Demonstrate how repeated machine information creates update anomalies.
- Explain why a flat relation cannot naturally store a part without an associated job.
- Show how deleting a job-part relationship can also remove the only record of a part.

**Proof:** [Round 2 Notes](./round2-notes.md) · [Round 2 SQL](./task2.sql)

### 3. Build a Normalized 3NF Schema

- Create a flat dataset containing 200,000 job-part rows.
- Separate the data into `machine`, `job`, `part` and `job_part`.
- Use primary keys, foreign keys and a composite key to preserve relationships.
- Compare row counts and check database integrity.

**Proof:** [Round 3 SQL](./task3.sql)

### 4. Compare Normalized and Denormalized Designs

- Build a denormalized `report_jobpart` table from the normalized tables.
- Compare the reporting queries and inspect their query plans.
- Understand the trade-off between joins in a normalized schema and simpler reporting queries in a denormalized table.

**Proof:** [Round 4 SQL](./task4.sql) · [Benchmark SQL](./task4-benchmark.sql)

### 5. Measure Update Cost and Storage Overhead

- Compare the number of rows affected by a machine-site update.
- Measure storage used by the normalized tables and denormalized reporting table.
- Evaluate the additional cost of duplicated information.

**Proof:** [Round 5 Notes](./round5-notes.md) · [Round 5 SQL](./task5.sql)

### 6. Make and Defend a Schema Design Decision

- Recommend a primary storage design based on data integrity and update cost.
- Explain when denormalized reporting data may be useful.
- Consider how reporting data should be refreshed to remain consistent with its normalized source.

**Proof:** [Round 6 Decision Memo](./decision-memo.md)

### 7. Reflect on Learning and Future Improvements

- Explain what functional dependencies and normalization taught you.
- Reflect on the update-cost difference between normalized and denormalized designs.
- Identify improvements to benchmark methodology and index testing.
- Summarize when normalization and denormalization are appropriate.

**Proof:** [Module 5 Reflection](./Reflections/ref05.md)

## 📦 Artifacts & Stretchers

### Core Documentation

- [Normalization Notes](./normalization-notes.md)
- [Round 2 — Break It](./round2-notes.md)
- [Round 5 — Price It](./round5-notes.md)
- [Round 6 — Decision Memo](./decision-memo.md)

### SQL Scripts

- [Round 2 — Anomaly Demonstration](./task2.sql)
- [Round 3 — Build the 3NF Schema](./task3.sql)
- [Round 4 — Query and Reporting Comparison](./task4.sql)
- [Round 4 — Benchmark Queries](./task4-benchmark.sql)
- [Round 5 — Update and Storage Measurements](./task5.sql)

### Database and Visual Evidence

- [SQLite Database](./normalize.db)
- [ER Diagram / Visual Evidence](./image.png)

## 📊 Key Benchmark Results

| Measurement | Normalized Design | Denormalized Design |
|---|---:|---:|
| Rows touched by machine-site update | 1 | 4,000 |
| Storage used | 4,071,424 bytes | 11,091,968 bytes |
| Update time | 0.008452 seconds | 0.025378 seconds |

The denormalized reporting table uses approximately **2.72 times** as much storage as the normalized tables.

## 💡 Final Design Decision

The normalized 3NF schema is recommended as the primary design for operational data because it reduces duplicated information and prevents update, insert and delete anomalies.

A denormalized reporting table can still be useful when analytical read performance and simpler reporting queries are important. However, it should be refreshed carefully to remain consistent with the normalized source data.

## 🔗 Related Modules

- [Module 02 — Data Contracts & Reading Legacy Schemas](../Module02/README.md)
- [Module 03 — LLM-Assisted SQL and Query Profiling](../Module03/README.md)
- [Module 04 — Data Integrity, Constraints & Edge Triggers](../Module04/README.md)
- [Module 06a — Analytical Engine](../Module06a/README.md)
- [Module 06b — Polyglot Persistence & the Decision](../Module06b/README.md)
