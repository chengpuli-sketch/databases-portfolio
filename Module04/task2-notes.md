# Module 4 – Task 2: UPSERT and Python CSV Ingestion

## Objective

Use SQLite UPSERT and Python to import sensor readings from a CSV file without creating duplicate records.

## Unique Index

Created a unique index on:

`reading(sensor_id, ts)`

This prevents duplicate readings for the same sensor and timestamp.

## UPSERT

Used `INSERT ... ON CONFLICT ... DO UPDATE` to update an existing reading when the sensor ID and timestamp already exist.

## Python Ingestion

Created `ingest.py` using:

- Python `csv` module
- SQLite `sqlite3` module
- `executemany()` for batch insertion
- Parameterized SQL
- UPSERT conflict handling

## Test Results

- CSV rows processed: 4
- Total readings after first import: 5
- Total readings after repeated import: 5

## Conclusion

The Python ingestion script successfully imported sensor readings from CSV. Running the script repeatedly did not create duplicate records because the unique index and UPSERT logic handled conflicts correctly.