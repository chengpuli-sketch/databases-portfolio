
import sqlite3

# Connect to the warehouse database
conn = sqlite3.connect("Module03/warehouse.db")
cursor = conn.cursor()

print("SQL Injection Demo")

# Normal user input
user_input = "' OR '1'='1"

# 1. Unsafe query: string concatenation
unsafe_query = (
    "SELECT * FROM customer WHERE name = '" + user_input + "'"
)

print("\nUnsafe query:")
print(unsafe_query)

cursor.execute(unsafe_query)
unsafe_results = cursor.fetchall()
print("Rows returned by unsafe query:", len(unsafe_results))

# 2. Safe query: parameterized query
safe_query = "SELECT * FROM customer WHERE name = ?"

print("\nSafe parameterized query:")
cursor.execute(safe_query, (user_input,))
safe_results = cursor.fetchall()
print("Rows returned by safe query:", len(safe_results))

conn.close()
