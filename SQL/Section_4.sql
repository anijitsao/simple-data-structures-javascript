-- Section 4: Expert — Window Functions, Analytical Queries & Edge Cases (Q91–Q120)
-- 91
SELECT product_name, product_id, price,
RANK() OVER (ORDER BY price DESC),
DENSE_RANK() OVER (ORDER BY price DESC)
FROM products;

-- 92
SELECT customer_id, full_name, signup_date,
ROW_NUMBER() OVER(ORDER BY signup_date ASC, customer_id ASC)
FROM customer;

-- 93
SELECT order_id, customer_id,
ROW_NUMBER() OVER (
  PARTITION BY customer_id
  ORDER BY order_date ASC, order_id ASC)
FROM delivery;

-- 94
WITH order_total AS (
    SELECT COUNT(*) AS order_count,
    COALESCE(SUM(o.quantity * o.unit_price),0) AS total_revenue,
    d.order_date
FROM orders AS o
RIGHT JOIN delivery AS d
ON o.order_id = d.order_id
GROUP BY d.order_date
ORDER BY d.order_date ASC)

SELECT order_count, total_revenue,
  SUM(total_revenue) OVER(
  ORDER BY order_date ASC) AS running_total_revenue,
  order_date
FROM order_total;

-- 95
SELECT product_name, category, price,
  DENSE_RANK() OVER(PARTITION BY category ORDER BY price DESC) AS price_rank
FROM products;

-- 96
WITH product_ranks AS (
  SELECT product_name, category, price,
  RANK() OVER(PARTITION BY category ORDER BY price DESC) AS price_rank
FROM products)

SELECT * FROM product_ranks
WHERE price_rank = 1;

-- 97
SELECT customer_id, order_date,
  LAG(order_date, 1) OVER(PARTITION BY customer_id ORDER BY order_date ASC) AS previous_order_date,
  COALESCE(order_date - LAG(order_date, 1) OVER(PARTITION BY customer_id ORDER BY order_date ASC),0) AS actual_lag
FROM delivery;

-- 98
SELECT customer_id, order_id, order_date,
  LEAD(order_date, 1) OVER(PARTITION BY customer_id ORDER BY order_date ASC) AS next_order_date
FROM delivery;

-- 99
SELECT customer_id, order_id, order_date,
  LAG(order_date, 1) OVER(PARTITION BY customer_id ORDER BY order_date ASC) AS previous_order_date,
  COALESCE(order_date - LAG(order_date, 1) OVER(PARTITION BY customer_id ORDER BY order_date ASC),0) AS actual_lag
FROM delivery;

-- 100
SELECT order_id, order_item_id, product_id, (quantity * unit_price) AS line_total,
  ROUND( 100 * (quantity * unit_price) / SUM(quantity * unit_price) OVER(PARTITION BY order_id), 2) AS revenue_share_pct

FROM orders;

-- 101
SELECT product_id, product_name, stock_qty,
  ROUND(100 * stock_qty / SUM(stock_qty) OVER (), 2) AS stock_share_pct
FROM products;

-- 102
SELECT product_id, product_name, category, stock_qty,
  ROUND(100 * stock_qty / SUM(stock_qty) OVER (PARTITION BY category), 2) AS category_stock_share_pct
FROM products;

WITH order_totals AS (
  SELECT order_id, SUM(quantity * unit_price) AS order_amount
  FROM orders
  GROUP BY order_id
)
SELECT order_id, order_amount,
       AVG(order_amount) OVER (ORDER BY order_id ASC ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) AS moving_avg_2_orders
FROM order_totals;

-- 104
WITH customer_orders AS (
  SELECT c.customer_id, c.full_name, d.order_id, d.order_date, o.product_id, p.product_name
  FROM customer AS c
  LEFT JOIN delivery AS d
  ON c.customer_id = d.customer_id
  LEFT JOIN orders AS o
  ON d.order_id = o.order_id
  LEFT JOIN products AS p
  ON o.product_id = p.product_id
)

SELECT DISTINCT customer_id, full_name,
  FIRST_VALUE(product_name) OVER(PARTITION BY customer_id ORDER BY order_date ASC, product_id ASC) AS first_product,
  LAST_VALUE(product_name) OVER(PARTITION BY customer_id ORDER BY order_date ASC, product_id ASC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS last_product

FROM customer_orders;

-- 105
SELECT product_id,
  product_name,
  price,
  NTILE(3) OVER(ORDER BY price ASC) AS price_tier
FROM products;
