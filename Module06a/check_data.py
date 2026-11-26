
import sqlite3

con = sqlite3.connect('Module06a/history.db')

result = con.execute("""
    SELECT ROUND(SUM(part_price), 2)
    FROM report_history
""").fetchone()

print("SQLite total:", result[0])
con.close()
