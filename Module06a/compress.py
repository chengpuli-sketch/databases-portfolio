
import duckdb
from pathlib import Path

here = Path(__file__).parent
source = here / "report_history.parquet"
target = here / "report_history_zstd.parquet"

con = duckdb.connect()

con.execute(f"""
    COPY (
        SELECT * FROM read_parquet('{source}')
    )
    TO '{target}'
    (FORMAT PARQUET, COMPRESSION ZSTD)
""")

print("Original MB:", round(source.stat().st_size / 1e6, 2))
print("ZSTD MB:", round(target.stat().st_size / 1e6, 2))

con.close()
