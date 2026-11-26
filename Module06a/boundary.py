
import sqlite3
import duckdb
import time
from pathlib import Path

N = 1000
here = Path(__file__).parent

def measure(fn):
    start = time.perf_counter()
    fn()
    return round((time.perf_counter() - start) * 1000, 2)

# SQLite single-row inserts
sq = sqlite3.connect(":memory:")
sq.execute("CREATE TABLE items(id INTEGER PRIMARY KEY, value TEXT)")

def sqlite_inserts():
    for i in range(N):
        sq.execute("INSERT INTO items VALUES (?, ?)", (i, f"value-{i}"))
    sq.commit()

sqlite_insert_ms = measure(sqlite_inserts)

# DuckDB single-row inserts
duck = duckdb.connect(":memory:")
duck.execute("CREATE TABLE items(id INTEGER, value VARCHAR)")

def duck_inserts():
    for i in range(N):
        duck.execute("INSERT INTO items VALUES (?, ?)", [i, f"value-{i}"])

duck_insert_ms = measure(duck_inserts)

# DuckDB executemany
duck.execute("DELETE FROM items")

def duck_batch():
    duck.executemany(
        "INSERT INTO items VALUES (?, ?)",
        [(i, f"value-{i}") for i in range(N)]
    )

duck_batch_ms = measure(duck_batch)

# Point lookups
def sqlite_lookups():
    for i in range(N):
        sq.execute("SELECT value FROM items WHERE id=?", (i,)).fetchone()

def duck_lookups():
    for i in range(N):
        duck.execute("SELECT value FROM items WHERE id=?", [i]).fetchone()

sqlite_lookup_ms = measure(sqlite_lookups)
duck_lookup_ms = measure(duck_lookups)

print("SQLite 1000 inserts:", sqlite_insert_ms, "ms")
print("DuckDB 1000 inserts:", duck_insert_ms, "ms")
print("DuckDB executemany:", duck_batch_ms, "ms")
print("SQLite 1000 lookups:", sqlite_lookup_ms, "ms")
print("DuckDB 1000 lookups:", duck_lookup_ms, "ms")

sq.close()
duck.close()
