
import duckdb
from pathlib import Path

here = Path(__file__).parent
pq = here / "report_history.parquet"

con = duckdb.connect()

result = con.execute(f"""
    EXPLAIN ANALYZE
    SELECT machine_id, site, technician,
           SUM(part_price) AS cost
    FROM read_parquet('{pq}')
    WHERE done_on >= DATE '2026-01-01'
    GROUP BY machine_id, site, technician
""").fetchall()

for row in result:
    print(row)

con.close()
