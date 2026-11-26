# Module 4 – Task 4: Access Control

## Objective

Explore SQLite access control using database views and read-only connections.

## 1. Machine Health View

Created a view called `machine_health`.

The view displays:
- Machine ID
- Sensor metric
- Maximum reading value (peak)
- Number of readings (n)

The view joins the `sensor` and `reading` tables and groups the results by machine and metric.

## 2. Read-only Connection

Opened the database using:

`file:Module04/edge.db?mode=ro`

Tested a SELECT query:

```sql
SELECT COUNT(*) FROM reading;
```

Result: 6 readings.

## 3. Write Protection Test

Attempted to execute:

```sql
DELETE FROM reading;
```

SQLite rejected the operation with:

`attempt to write a readonly database`

This confirms that the read-only connection allows queries but prevents database modifications.

## 4. SQLite vs PostgreSQL Access Control

SQLite does not provide built-in database users, roles, or GRANT statements.

SQLite access control mainly relies on:
- Operating system file permissions
- Read-only database connections
- Views to expose selected data

PostgreSQL provides server-side user accounts, roles, and GRANT/REVOKE permissions.

## Conclusion

The machine_health view successfully provides a summarized view of sensor data. The read-only connection successfully allowed reading while blocking deletion. This demonstrates basic access control in SQLite.