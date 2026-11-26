# Task 6 - Load Real Telemetry and Query It

## Goal

Load machine telemetry data into SQLite and use SQL queries to answer questions about machine readings and vibration alarms.

## Database

- Database file: `Module01/telemetry.db`
- Table: `readings`
- Total records: 172,800

## Query 1: Readings per Machine

```sql
SELECT machine, COUNT(*) AS n
FROM readings
GROUP BY machine;
```

### Result

| Machine | Number of Readings |
|---|---:|
| cnc-01 | 57,600 |
| cnc-02 | 57,600 |
| cnc-03 | 57,600 |

The query returned 57,600 readings for each machine. The total number of readings is 172,800, which matches the record count in the database.

## Query 2: Peak Vibration per Machine

```sql
SELECT machine, MAX(vib_rms) AS peak_vib
FROM readings
GROUP BY machine;
```

### Result

| Machine | Peak Vibration (mm/s) |
|---|---:|
| cnc-01 | 2.398 |
| cnc-02 | 3.168 |
| cnc-03 | 2.550 |

The highest vibration value was observed on cnc-02 at 3.168 mm/s. All three machines had peak vibration values above the alarm threshold of 2.0 mm/s.

## Query 3: Readings Above the Vibration Alarm Threshold

The alarm threshold is 2.0 mm/s.

```sql
SELECT COUNT(*)
FROM readings
WHERE vib_rms > 2.0;
```

### Result

A total of 11,714 readings had vibration values above the alarm threshold of 2.0 mm/s. These readings may indicate potential vibration problems and should be investigated further.

## Conclusion

These queries help identify the number of readings collected by each machine, the highest vibration value observed for each machine, and the number of readings that exceeded the vibration alarm threshold.

The query results should be verified against the local SQLite database.

## Data Loading Verification

The source CSV file contains 172,800 data rows. The local SQLite database also contains 172,800 records in the `readings` table.

The CSV and database row counts match. Since the database already contains the expected records, the loading script was not executed again to avoid duplicate inserts.

The database schema was inspected using `PRAGMA table_info(readings)`. The table contains five columns: `ts`, `machine`, `temp_c`, `vib_rms`, and `spindle_load`.
