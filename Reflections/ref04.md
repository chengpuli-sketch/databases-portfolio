# Module 4 Reflection – Data Integrity, Constraints & Edge Triggers

## 1. What I Learned

In this module, I learned how to enforce data integrity directly in SQLite.

I explored several database constraints:

- NOT NULL
- UNIQUE
- CHECK
- PRIMARY KEY
- FOREIGN KEY
- STRICT tables

I also learned how generated columns can calculate values automatically.

## 2. UPSERT and Data Ingestion

I used `ON CONFLICT DO UPDATE` to prevent duplicate sensor readings.

I created a Python script using the `csv` and `sqlite3` modules to import sensor data in batches with `executemany()`.

Running the script multiple times did not create duplicate records.

## 3. Triggers and Audit Logging

I created two triggers:

- A vibration alarm trigger that automatically records readings above 2.0 mm/s.
- An audit trigger that records old and new values when a reading is updated.

This showed me how database triggers can enforce business rules and maintain an audit trail.

## 4. Access Control

I created a `machine_health` view to summarize sensor readings.

I also tested a read-only SQLite connection. SELECT queries worked, but DELETE operations were rejected.

I learned that SQLite relies mainly on file permissions, views, and read-only connections rather than built-in database users and roles.

## 5. Challenges

One challenge was handling CSV column names and reading all CSV records correctly in Python.

I also learned that SQLite foreign key enforcement must be enabled separately for each database connection.

## 6. Conclusion

This module helped me understand that data integrity should be enforced at database level rather than relying only on application code.

I now have practical experience with constraints, generated columns, UPSERT, Python batch ingestion, triggers, audit logging, views, and read-only connections.

These techniques are useful for building reliable edge data systems.