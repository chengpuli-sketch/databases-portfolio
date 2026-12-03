
import sqlite3
import threading
import time
from pathlib import Path

DB = Path(__file__).parent / "concurrency.db"

con = sqlite3.connect(DB)
con.execute("""
    CREATE TABLE IF NOT EXISTS machine(
        machine_id INTEGER PRIMARY KEY,
        site TEXT NOT NULL,
        parts_produced INTEGER NOT NULL DEFAULT 0
    )
""")
con.execute("INSERT OR IGNORE INTO machine VALUES (1, 'bielefeld', 0)")
con.execute("UPDATE machine SET parts_produced = 0 WHERE machine_id = 1")
con.commit()
con.close()

def writer1():
    con = sqlite3.connect(DB, timeout=5)
    con.execute("BEGIN IMMEDIATE")
    con.execute("""
        UPDATE machine
        SET parts_produced = parts_produced + 1
        WHERE machine_id = 1
    """)
    print("Writer 1 updated the row and holds the write lock.")
    time.sleep(2)
    con.commit()
    print("Writer 1 committed.")
    con.close()

def writer2():
    time.sleep(0.2)
    con = sqlite3.connect(DB, timeout=0.2)
    start = time.perf_counter()
    try:
        con.execute("""
            UPDATE machine
            SET parts_produced = parts_produced + 1
            WHERE machine_id = 1
        """)
        con.commit()
        print("Writer 2 committed.")
    except sqlite3.OperationalError as e:
        elapsed = (time.perf_counter() - start) * 1000
        print(f"Writer 2 waited {elapsed:.1f} ms: {e}")
        con.rollback()
    finally:
        con.close()

t1 = threading.Thread(target=writer1)
t2 = threading.Thread(target=writer2)

t1.start()
t2.start()
t1.join()
t2.join()

con = sqlite3.connect(DB)
print("Final parts_produced:",
      con.execute(
          "SELECT parts_produced FROM machine WHERE machine_id = 1"
      ).fetchone()[0])
con.close()
