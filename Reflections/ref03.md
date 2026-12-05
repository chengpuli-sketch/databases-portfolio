# Module 03 Reflection

## What I learned

I learned how to analyze SQL queries using EXPLAIN QUERY PLAN and how indexes can improve query performance. I also learned that query optimization should preserve the original query results. In addition, I practiced using Python with SQLite and understood why parameterized queries are important for preventing SQL injection.

## What surprised me

I was surprised that SQLite initially scanned the order_line table before using indexes. After adding indexes on order dates and order-line relationships, the query plan changed and avoided a full scan of order_line. I was also surprised that unsafe SQL string concatenation could return 2,000 customer records, while the parameterized query treated the input as plain text and returned zero rows.

## What I would improve

I would improve the performance tests by running queries multiple times under consistent conditions and comparing median execution times. I would also test different index combinations and examine whether they improve performance without creating unnecessary storage or write overhead.

## My design takeaway

Good SQL development requires both performance and security. Indexes can improve query execution, but they should be selected based on query patterns. Parameterized queries should be used to protect user input and prevent SQL injection.
