### Task 3 – SQL Injection Demo

A Python script was created to demonstrate SQL injection using SQLite.

The unsafe query uses string concatenation to insert user input directly into the SQL statement.

The test input was:

`' OR '1'='1`

The unsafe query returned 2,000 customer records because the injected condition was always true.

The safe query uses a parameterized statement with a question mark (`?`) placeholder.

The parameterized query treated the input as plain text and returned 0 rows.

This demonstrates why parameterized queries are important for preventing SQL injection attacks.