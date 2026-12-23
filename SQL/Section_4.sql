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
