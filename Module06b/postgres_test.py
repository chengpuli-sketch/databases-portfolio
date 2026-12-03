

import psycopg

print("Starting PostgreSQL connection...", flush=True)

try:
    conn = psycopg.connect(
        host="127.0.0.1",
        port=5432,
        dbname="pod06",
        user="pod06",
        password="YOUR_PASSWORD",
        sslmode="disable",
        connect_timeout=5
    )

    print("Connection successful!", flush=True)

    with conn.cursor() as cur:
        cur.execute("SELECT * FROM machine;")
        print("Machine data:", cur.fetchall(), flush=True)

    conn.close()

except Exception as e:
    print("Connection failed:", repr(e), flush=True)

