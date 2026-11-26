"""Load machine telemetry CSV data into a local SQLite database."""

import csv
import sqlite3
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent
CSV_FILE = BASE_DIR / "telemetry.csv"
DB_FILE = BASE_DIR / "telemetry.db"


def main():
    if not CSV_FILE.exists():
        raise FileNotFoundError(f"CSV file not found: {CSV_FILE}")

    with CSV_FILE.open("r", newline="", encoding="utf-8") as csvfile:
        reader = csv.DictReader(csvfile)

        with sqlite3.connect(DB_FILE) as connection:
            connection.execute("""
                CREATE TABLE IF NOT EXISTS readings (
                    ts TEXT NOT NULL,
                    machine TEXT NOT NULL,
                    temp_c REAL,
                    vib_rms REAL,
                    spindle_load REAL
                )
            """)

            connection.executemany(
                """
                INSERT INTO readings
                    (ts, machine, temp_c, vib_rms, spindle_load)
                VALUES (?, ?, ?, ?, ?)
                """,
                (
                    (
                        row["ts"],
                        row["machine"],
                        float(row["temp_c"]),
                        float(row["vib_rms"]),
                        float(row["spindle_load"]),
                    )
                    for row in reader
                ),
            )

            total = connection.execute(
                "SELECT COUNT(*) FROM readings"
            ).fetchone()[0]

            print(f"Loaded data. Total readings in database: {total:,}")


if __name__ == "__main__":
    main()
