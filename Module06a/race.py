
import sqlite3
import statistics
import time
from pathlib import Path
import duckdb

RUNS = 5
here = Path(__file__).parent
sq = sqlite3.connect(here / "history.db")
duck = duckdb.connect()
pq = str(here / "report_history.parquet")

DASHBOARD = """
SELECT machine_id, site, technician, SUM(part_price) AS cost
FROM {src}
WHERE done_on >= '2026-01-01'
GROUP BY machine_id, site, technician
"""

MONTHLY = """
SELECT strftime(done_on, '%Y-%m') AS month, machine_id,
       COUNT(*) AS jobs, SUM(part_price) AS cost
FROM {src}
GROUP BY month, machine_id
ORDER BY month, machine_id
"""

def timed_ms(fn):
    t0 = time.perf_counter()
    fn()
    return (time.perf_counter() - t0) * 1000

for name, sql in (("dashboard", DASHBOARD), ("monthly", MONTHLY)):
    run_sqlite = lambda: sq.execute(
        sql.format(src="report_history")
    ).fetchall()

    run_duckdb = lambda: duck.execute(
        sql.format(src=f"read_parquet('{pq}')")
    ).fetchall()

    run_sqlite()
    run_duckdb()

    sqlite_times = []
    duckdb_times = []

    for _ in range(RUNS):
        sqlite_times.append(timed_ms(run_sqlite))
        duckdb_times.append(timed_ms(run_duckdb))

    print(f"\n{name}")
    print("SQLite median:", round(statistics.median(sqlite_times), 2), "ms")
    print("SQLite spread:", round(min(sqlite_times), 2), "-", round(max(sqlite_times), 2), "ms")
    print("DuckDB median:", round(statistics.median(duckdb_times), 2), "ms")
    print("DuckDB spread:", round(min(duckdb_times), 2), "-", round(max(duckdb_times), 2), "ms")

sq.close()
duck.close()
