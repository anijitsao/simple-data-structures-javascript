-- Section 1: Beginner — Filtering, Sorting & Basic Projections (Q1–Q30)
-- 1
SELECT * FROM customer;

-- 2
SELECT full_name, city FROM customer;

-- 3
SELECT DISTINCT city FROM customer;

-- 4
SELECT * FROM customer WHERE city = 'Kolkata';

-- 5
SELECT * FROM products WHERE category = 'Electronics';

-- 6
SELECT * FROM products WHERE price > 2000;

-- 7
SELECT *  FROM products WHERE stock_qty = 0;

-- 8
SELECT * FROM customer WHERE signup_date >= '2025-03-01';

-- 9
SELECT * FROM delivery WHERE status = 'Delivered';

-- 10
SELECT * FROM delivery WHERE status NOT IN ('Delivered', 'Cancelled');

-- 11
SELECT * FROM products ORDER BY price DESC;

-- 12
SELECT * FROM customer ORDER BY full_name ASC;

-- 13
SELECT * FROM products ORDER BY price DESC LIMIT 3;

-- 14
SELECT * FROM products WHERE product_name LIKE '%Desk%';

-- 15
SELECT * FROM customer WHERE email LIKE '%@example.in';

-- 16
SELECT * FROM products WHERE price >= 600 AND price <= 2500;
-- or use this
SELECT * FROM products WHERE price BETWEEN 600 AND 2500;

-- 17
SELECT * FROM orders WHERE quantity > 1;

-- 18
SELECT * FROM delivery WHERE order_date BETWEEN '2025-04-01' AND '2025-04-30';

-- 19
SELECT product_name, price * stock_qty AS line_value FROM products;

-- 20
SELECT * FROM customer WHERE customer_id IN (1, 3, 5);

-- 21
SELECT * FROM orders ORDER BY order_id ASC, order_item_id DESC;

-- 22
SELECT * FROM products WHERE category IN ('Kitchen', 'Accessories');

-- 23
SELECT order_id, customer_id, status FROM delivery WHERE order_date < '2025-04-15';

-- 24
SELECT * FROM customer WHERE full_name LIKE 'R%' OR full_name LIKE 'P%';

-- 25
SELECT product_id, product_name, stock_qty FROM products WHERE stock_qty < 20;

-- 26
SELECT * FROM orders WHERE order_id = 1001;

-- 27
SELECT customer_id, full_name, signup_date FROM customer ORDER BY signup_date ASC;

-- 28
SELECT * FROM delivery WHERE status = 'Pending';

-- 29
SELECT product_name, price FROM products WHERE price < 1500;

-- 30
SELECT * FROM delivery ORDER by order_date ASC LIMIT 2;
