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
