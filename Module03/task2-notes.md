### Task 2 – Index Performance

Three indexes were created:

- `ix_orders_ordered_on` on `orders(ordered_on)`
- `ix_orderline_order` on `order_line(order_id)`
- `ix_orderline_product` on `order_line(product_id)`

After creating the indexes, the query execution plan changed.

SQLite now uses `ix_orders_ordered_on` to search orders within the specified date range and `ix_orderline_order` to find matching order lines.

The previous execution plan scanned the entire order_line table. After indexing, SQLite uses the order_line index instead.

The query returned the same results as Task 1, confirming that the indexes did not change the query output.

The measured execution time for the final SELECT statement was approximately 0.680 seconds. The index creation statements also took time to execute.

The execution plan still uses temporary B-trees for GROUP BY, COUNT(DISTINCT), and ORDER BY.