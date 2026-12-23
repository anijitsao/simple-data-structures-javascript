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

-- 79
WITH ov AS (
  SELECT order_id, SUM(quantity * unit_price) AS order_value
  FROM orders
  GROUP BY order_id
),
cd AS (
  SELECT c.full_name, d.order_id
  FROM customer AS c
  JOIN delivery AS d
  ON c.customer_id = d.customer_id
)

SELECT cd.full_name,  ov.order_id, ov.order_value
FROM cd
JOIN ov
ON cd.order_id = ov.order_id
ORDER BY order_value DESC
LIMIT 1;

-- 80
WITH ov AS (
  SELECT order_id, SUM(quantity * unit_price) AS order_value
  FROM orders
  GROUP BY order_id
),
cd AS (
  SELECT c.full_name, c.city, d.order_id
  FROM customer AS c
  LEFT JOIN delivery AS d
  ON c.customer_id = d.customer_id
)

SELECT cd.city, COALESCE(SUM(ov.order_value),0) total_city_revenue
FROM cd
LEFT JOIN ov
ON cd.order_id = ov.order_id
GROUP BY cd.city;

-- 81
SELECT order_id, COALESCE(COUNT(order_item_id),0) AS items_count FROM orders WHERE order_id IN(
  SELECT order_id
  FROM delivery
  WHERE status = 'Cancelled'
)
GROUP BY order_id;

-- 82
WITH customer_purchase_values AS(
  SELECT c.full_name, COALESCE(SUM(o.quantity * o.unit_price),0) AS total_order_value
  FROM customer AS c
  LEFT JOIN delivery AS d
  ON c.customer_id = d.customer_id
  LEFT JOIN orders AS o
  ON d.order_id = o.order_id
  GROUP BY c.full_name
)

SELECT full_name,
  total_order_value AS individual_spend,
  SUM(total_order_value) OVER () AS total_revenue,
  ROUND (total_order_value * 100 / SUM(total_order_value) OVER (),2) AS individual_share
FROM customer_purchase_values;

-- 83
SELECT *
FROM products
WHERE category IN(
    SELECT category FROM products
    GROUP BY category
    HAVING SUM(stock_qty) > 30
);

-- 84
WITH customer_ordered_products AS (
  SELECT c.customer_id, c.full_name, d.order_id, o.product_id
  FROM customer AS c
  JOIN delivery AS d
  ON c.customer_id = d.customer_id
  JOIN orders AS o
  ON d.order_id = o.order_id
)

SELECT COUNT(DISTINCT product_id) AS distinct_product_ordered, full_name
FROM customer_ordered_products
GROUP BY customer_id, full_name
HAVING COUNT(DISTINCT product_id) > 1;

--85
SELECT * FROM delivery
WHERE order_date IN(
    SELECT MAX(order_date) FROM delivery
);

-- 86
SELECT c.full_name,
  c.signup_date,
  MIN(d.order_date) AS first_order_date,
  (MIN(d.order_date)- c.signup_date) AS days_to_first_order
FROM customer AS c
JOIN delivery AS d
ON c.customer_id = d.customer_id
GROUP BY c.customer_id;

-- 87
SELECT d.order_id,
  CASE
     WHEN o.order_item_id IS NOT NULL THEN 'Has_items'
     ELSE 'No_items'
  END AS items_status
FROM delivery AS d
LEFT JOIN orders AS o
ON d.order_id = o.order_id;

-- 88
SELECT p.category, COUNT(*) AS count_of_orders
FROM products AS p
LEFT JOIN orders AS o
ON p.product_id = o.product_id
GROUP BY p.category
HAVING COUNT(*) < 2;

-- 89
WITH orders_total AS (
  SELECT order_id, SUM(quantity * unit_price) AS order_value
  FROM orders
  GROUP BY order_id
),

 customer_orders AS(
  SELECT c.customer_id, c.full_name, d.order_id
  FROM customer AS c
  LEFT JOIN delivery AS d
  ON c.customer_id = d.customer_id
 )

SELECT co.full_name, COALESCE(SUM(ot.order_value), 0) AS individual_spend
FROM orders_total AS ot
RIGHT JOIN customer_orders AS co
ON ot.order_id = co.order_id
GROUP BY co.customer_id, co.full_name
HAVING COALESCE(SUM(ot.order_value), 0) >= 5000;

-- 90
SELECT c.*
FROM customer c
WHERE NOT EXISTS (
  SELECT 1 FROM delivery d
  WHERE d.customer_id = c.customer_id AND d.status = 'Delivered'
);
