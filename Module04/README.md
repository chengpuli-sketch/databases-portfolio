# Module 4 – Data Integrity, Constraints & Edge Triggers

## Project Overview

This module explores how SQLite can enforce data integrity and business rules directly at database level.

The project simulates an edge data gateway that collects sensor readings from industrial machines.

## Learning Objectives

- Enforce data integrity using SQLite constraints.
- Use STRICT tables and generated columns.
- Prevent duplicate records using UPSERT.
- Import CSV data using Python and SQLite.
- Use triggers for automatic alarms and audit logging.
- Explore database views and read-only connections.

## Project Structure

```text
Module04/
│
├── setup.sql
├── edge.db
├── task1.sql
├── task1-notes.md
├── task2.sql
├── task2-notes.md
├── readings.csv
├── ingest.py
├── task3.sql
├── task3-notes.md
├── task4.sql
├── task4-notes.md
├── README.md
└── Reflections/
    └── ref04.md
```

## Task 1 – Data Integrity Constraints

Implemented and tested:

- PRIMARY KEY
- NOT NULL
- UNIQUE
- CHECK
- FOREIGN KEY
- STRICT tables
- Generated columns

Invalid records were rejected by SQLite.

## Task 2 – UPSERT and Python Ingestion

Created a unique index on `(sensor_id, ts)`.

Used `ON CONFLICT DO UPDATE` to prevent duplicate readings.

Created a Python ingestion script using:

- `csv`
- `sqlite3`
- `executemany()`

Repeated CSV imports did not create duplicate records.

## Task 3 – Triggers and Audit Logging

Created two triggers:

1. `trg_vib_alarm`: automatically records vibration readings above 2.0 mm/s.
2. `trg_reading_audit`: records old and new values when a reading is updated.

## Task 4 – Access Control

Created a `machine_health` view to summarize sensor readings.

Tested read-only connections using SQLite URI mode:

`mode=ro`

SELECT queries succeeded, while DELETE operations were rejected.

## Technologies Used

- SQLite
- SQL
- Python
- CSV
- Visual Studio Code
- PowerShell

## Key Takeaways

This project demonstrates how database-level constraints, UPSERT operations, triggers, audit logging, views, and read-only connections can improve data reliability and protect data integrity in an edge computing environment.

See `Reflections/ref04.md` for the learning reflection.
