-- Section 3: Advanced — Subqueries, CTEs & Data Logic (Q61–Q90)

-- 61
SELECT *
FROM products
WHERE price IN (
  SELECT MAX(price) FROM products
);

-- 62
SELECT * FROM products
WHERE price > (SELECT AVG(price) FROM products);

-- 63
SELECT p.*
FROM products AS p
WHERE p.price >(
  SELECT AVG(p2.price)
  FROM products AS p2
  WHERE p.category = p2.category
);

-- Q64
WITH customer_spend AS (
  SELECT d.customer_id, SUM(o.quantity * o.unit_price) AS total_spend
  FROM delivery d
  JOIN orders o ON d.order_id = o.order_id
  GROUP BY d.customer_id
)
SELECT c.full_name, cs.total_spend
FROM customer_spend cs
JOIN customer c ON cs.customer_id = c.customer_id
WHERE cs.total_spend > (SELECT AVG(total_spend) FROM customer_spend);

-- 65
SELECT * FROM products WHERE price > (
  SELECT MAX(price) FROM products WHERE category = 'Kitchen'
);
-- or use this query
SELECT * FROM products
WHERE price > ALL (SELECT price FROM products WHERE category = 'Kitchen');

-- 66
SELECT * FROM customer
WHERE signup_date < (
  SELECT signup_date FROM customer WHERE full_name = 'Rohan Verma'
);

-- 67
WITH tr AS (
  SELECT order_id, SUM(quantity * unit_price) AS total_revenue
  FROM orders
  GROUP BY order_id
)
SELECT *
FROM tr
WHERE total_revenue > 2000;

-- 68
WITH cdo AS(SELECT c.customer_id, c.full_name, d.order_id, o.quantity, o.unit_price
FROM customer AS c
LEFT JOIN delivery AS d
ON c.customer_id = d.customer_id
LEFT JOIN orders AS o
ON d.order_id = o.order_id)

SELECT full_name, COUNT(order_id) AS number_of_orders, COALESCE(SUM(quantity * unit_price), 0) AS total_spend
FROM cdo
GROUP BY full_name;

-- 69
SELECT DISTINCT(price), product_id, product_name
FROM products
ORDER BY price DESC
LIMIT 1 OFFSET 1;
-- or use this query
SELECT MAX(price) AS second_highest_price
FROM products
WHERE price < (SELECT MAX(price) FROM products);

-- 70
WITH order_signup AS (SELECT d.order_id, d.order_date, d.status, c.signup_date
FROM delivery AS d
JOIN customer AS c
ON d.customer_id = c.customer_id)

SELECT *
FROM order_signup
WHERE order_date >= signup_date;

-- or use this query
SELECT d.*
FROM delivery d
JOIN customer c ON d.customer_id = c.customer_id
WHERE d.order_date >= c.signup_date;

-- 71
SELECT c.*
FROM customer AS c
WHERE EXISTS (
  SELECT 1
  FROM delivery AS d
  WHERE status = 'Delivered' AND d.customer_id = c.customer_id
);

-- 72
SELECT p.*
FROM products AS p
WHERE NOT EXISTS(
  SELECT 1
  FROM orders AS o
  WHERE p.product_id = o.product_id
);

--73
SELECT o.*, p.price AS catalog_price
FROM orders o
JOIN products p ON o.product_id = p.product_id
WHERE o.unit_price <> p.price;

-- 74
SELECT c.full_name, SUM(o.quantity * o.unit_price) AS total_spend
FROM customer AS c
JOIN delivery AS d
ON c.customer_id = d.customer_id
JOIN orders AS o
ON d.order_id = o.order_id
GROUP BY c.customer_id, c.full_name
ORDER BY total_spend DESC
LIMIT 1;

-- 75
WITH revenue AS (
  SELECT p.category, SUM(o.quantity * o.unit_price) AS total_revenue
  FROM orders o
  JOIN products p ON o.product_id = p.product_id
  GROUP BY p.category
),
inventory AS (
  SELECT category, SUM(price * stock_qty) AS inventory_value
  FROM products
  GROUP BY category
)
SELECT inventory.category, COALESCE(revenue.total_revenue, 0) AS revenue, inventory.inventory_value
FROM inventory
LEFT JOIN revenue ON inventory.category = revenue.category;

-- 76
SELECT order_id, SUM(quantity) AS total_item_quantity
FROM orders
GROUP BY order_id
HAVING SUM(quantity) > 2;

-- 77
SELECT DISTINCT c.*, d.order_date
FROM customer AS c
JOIN delivery AS d
ON c.customer_id = d.customer_id
WHERE d.order_date BETWEEN '2025-04-01' AND '2025-04-30';

-- 78
WITH stock AS (SELECT product_id, stock_qty FROM products),

ordered AS (SELECT product_id, COALESCE(SUM(quantity),0) AS ordered_quantity
FROM orders
GROUP by product_id)

SELECT s.product_id, s.stock_qty, o.ordered_quantity
FROM stock AS s
LEFT JOIN ordered AS o
ON s.product_id = o.product_id
WHERE s.stock_qty < o.ordered_quantity;

-- or use this query
SELECT p.product_id, p.product_name, p.stock_qty, SUM(o.quantity) AS total_ordered
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name, p.stock_qty
HAVING p.stock_qty < SUM(o.quantity);
