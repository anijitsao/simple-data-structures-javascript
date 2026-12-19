-- Section 2: Intermediate — Aggregations, GROUP BY, HAVING & Joins (Q31–Q60)
-- 31
SELECT COUNT(customer_id) AS total_customers FROM customer;
-- or use the following query
SELECT COUNT(*) AS total_customers FROM customer;

-- 32
SELECT category, COUNT(*) AS product_count FROM products GROUP BY category;

-- 33
SELECT AVG(price) AS average_electronics_price FROM products WHERE category = 'Electronics';

-- 34
SELECT MAX(price) AS maximum_price, MIN(price) AS minimum_price FROM products;

-- 35
SELECT SUM(stock_qty) AS total_stock_qty FROM products;

-- 36
SELECT status, COUNT(*) AS status_count FROM delivery GROUP BY status;

-- 37
SELECT category, COUNT(*) AS product_count
FROM products
GROUP BY category
HAVING COUNT(*) >= 2;

-- 38
SELECT product_id, SUM(quantity) as total_product_sold
FROM orders
GROUP BY product_id;

-- 39
SELECT order_id, SUM(quantity * unit_price) AS total_revenue
FROM orders
GROUP BY order_id;

-- 40
SELECT order_id, SUM(quantity * unit_price) AS total_revenue
FROM orders
GROUP BY order_id
HAVING SUM(quantity * unit_price) > 3000;

-- 41
SELECT order_id, full_name, city, order_date, status
FROM delivery, customer
WHERE customer.customer_id = delivery.customer_id;

-- or use the following query
SELECT d.order_id, c.full_name, c.city, d.order_date, d.status
FROM delivery AS d
JOIN customer AS c
ON d.customer_id = c.customer_id;

-- 42
SELECT o.order_id, p.product_name, o.quantity, o.unit_price, (o.quantity * o.unit_price) as item_sub_total
FROM orders AS o
JOIN products as p
ON o.product_id = p.product_id;

-- 43
SELECT c.customer_id, c.full_name, d.order_id
FROM customer AS c
LEFT JOIN delivery AS d
ON c.customer_id = d.customer_id;

-- 44
SELECT * FROM customer
WHERE customer_id NOT IN (
  SELECT customer_id FROM delivery
);

-- or use the following query
SELECT c.*
FROM customer c
LEFT JOIN delivery d ON c.customer_id = d.customer_id
WHERE d.order_id IS NULL;

-- 45
SELECT p.product_id, p.product_name, COALESCE(SUM(o.quantity),0) AS total_quantity_ordered
FROM products AS p
LEFT JOIN orders AS o
ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name, o.quantity;

-- 46
SELECT p.*
FROM products AS p
LEFT JOIN orders AS o
ON p.product_id = o.product_id
WHERE o.quantity IS NULL;

-- 47
SELECT full_name, COALESCE(SUM(total_spending),0)
  FROM
(
  SELECT cd.full_name , (o.quantity * o.unit_price) AS total_spending
  FROM orders AS o
  RIGHT JOIN(
    SELECT c.full_name, d.order_id
    FROM customer AS c
    JOIN delivery AS d
    ON c.customer_id = d.customer_id
  ) AS cd
  ON o.order_id = cd.order_id
) AS customer_total_spending
GROUP BY full_name;

-- 48
SELECT city, COUNT(*) AS customer_count
FROM customer
GROUP BY city
ORDER BY customer_count DESC
LIMIT 1;

-- 49
SELECT COUNT(DISTINCT customer_id) AS active_customers FROM delivery;

-- 50
SELECT AVG(individual_order_value) AS average_order_value
  FROM (
    SELECT order_id, SUM(quantity * unit_price) individual_order_value
    FROM orders
    GROUP BY order_id
);

-- 51
SELECT c.full_name, d.order_id, d.order_date, d.status
FROM customer AS c
JOIN delivery AS d
ON c.customer_id = d.customer_id
WHERE d.status = 'Delivered';

-- 52
SELECT p.category , COALESCE(SUM(o.quantity),0) AS total_quantity_sold
FROM products AS p
LEFT JOIN orders AS o
ON p.product_id = o.product_id
GROUP BY p.category;

-- 53
SELECT c.full_name, c.city, COUNT(d.order_id) AS total_order_count
FROM customer AS c
LEFT JOIN delivery AS d
ON c.customer_id = d.customer_id
WHERE c.city IN ('Bengaluru', 'Mumbai')
GROUP BY c.full_name, c,city;

-- 54
SELECT d.*
FROM delivery AS d
LEFT JOIN orders AS o
ON d.order_id = o.order_id
WHERE o.order_id IS NULL;

-- 55
SELECT p.category , SUM(o.quantity * o.unit_price) AS total_revenue_generated
FROM products AS p
JOIN orders AS o
ON p.product_id = o.product_id
WHERE p.category = 'Electronics'
GROUP BY p.category;

-- 56
SELECT c.full_name, MIN(d.order_date) AS earliest_order_date, MAX(d.order_date) AS latest_order_date
FROM customer AS c
JOIN delivery AS d
ON c.customer_id = d.customer_id
GROUP BY c.full_name;

-- 57
SELECT order_id, COUNT(*) AS total_items FROM orders GROUP BY order_id;

-- 58
SELECT p.product_name, COALESCE(SUM(o.quantity * o.unit_price),0) AS total_revenue
FROM products AS p
LEFT JOIN orders AS o
ON p.product_id = o.product_id
GROUP BY p.product_name
ORDER BY total_revenue DESC;

-- 59
SELECT customer_id, COUNT(*) AS number_of_orders
FROM delivery
GROUP BY customer_id
HAVING count(*) > 1;

-- 60
SELECT c.full_name, d.order_id, d.order_date, SUM(o.quantity * o.unit_price) AS total_order_amount
FROM customer AS c
JOIN delivery AS d
ON c.customer_id = d.customer_id
JOIN orders AS o
ON d.order_id = o.order_id
GROUP BY c.full_name, d.order_id,  d.order_date;
