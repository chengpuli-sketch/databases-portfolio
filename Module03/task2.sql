.headers on
.mode box
.timer on

-- Create indexes
CREATE INDEX IF NOT EXISTS ix_orders_ordered_on
ON orders(ordered_on);

CREATE INDEX IF NOT EXISTS ix_orderline_order
ON order_line(order_id);

CREATE INDEX IF NOT EXISTS ix_orderline_product
ON order_line(product_id);

-- Check the query execution plan after creating indexes
EXPLAIN QUERY PLAN
SELECT c.city,
       COUNT(DISTINCT c.customer_id) AS customers,
       SUM(ol.qty * p.price) AS revenue
FROM customer c
JOIN orders o ON o.customer_id = c.customer_id
JOIN order_line ol ON ol.order_id = o.order_id
JOIN product p ON p.product_id = ol.product_id
WHERE o.ordered_on >= '2025-01-01'
  AND o.ordered_on < '2026-01-01'
GROUP BY c.city
ORDER BY revenue DESC;

-- Run the query again
SELECT c.city,
       COUNT(DISTINCT c.customer_id) AS customers,
       SUM(ol.qty * p.price) AS revenue
FROM customer c
JOIN orders o ON o.customer_id = c.customer_id
JOIN order_line ol ON ol.order_id = o.order_id
JOIN product p ON p.product_id = ol.product_id
WHERE o.ordered_on >= '2025-01-01'
  AND o.ordered_on < '2026-01-01'
GROUP BY c.city
ORDER BY revenue DESC;