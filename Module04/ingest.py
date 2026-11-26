


import csv
import sqlite3

DB_PATH = "Module04/edge.db"
CSV_PATH = "Module04/readings.csv"

sql = """
INSERT INTO reading (sensor_id, ts, value, interval_s)
VALUES (?, ?, ?, ?)
ON CONFLICT(sensor_id, ts)
DO UPDATE SET
    value = excluded.value,
    interval_s = excluded.interval_s;
"""

with open(CSV_PATH, newline="", encoding="utf-8-sig") as file:
    reader = csv.DictReader(file, skipinitialspace=True)

    if reader.fieldnames is None:
        raise ValueError("CSV file is empty.")

    reader.fieldnames = [name.strip() for name in reader.fieldnames]

    print("CSV headers:", reader.fieldnames)

    required = ["sensor_id", "ts", "value", "interval_s"]

    if reader.fieldnames != required:
        raise ValueError(f"Incorrect CSV headers: {reader.fieldnames}")

    rows = [
        (
            int(row["sensor_id"]),
            row["ts"].strip(),
            float(row["value"]),
            int(row["interval_s"])
        )
        for row in reader
    ]

with sqlite3.connect(DB_PATH) as conn:
    conn.execute("PRAGMA foreign_keys = ON")
    conn.executemany(sql, rows)

    count = conn.execute(
        "SELECT COUNT(*) FROM reading"
    ).fetchone()[0]

    print(f"Processed {len(rows)} CSV rows.")
    print(f"Total readings in database: {count}")
