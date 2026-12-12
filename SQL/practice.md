Here is a **120-question SQL practice set** (30 questions per section across **4 progressive sections**, from Beginner to Advanced) built directly on your four tables, followed by the complete SQL answer key.

### Schema Reference

* `customer(customer_id, full_name, email, city, signup_date)`
* `products(product_id, product_name, category, price, stock_qty)`
* `orders(order_item_id, order_id, product_id, quantity, unit_price)`
* `delivery(order_id, customer_id, order_date, status)`

---

### Sample tables with data

## Customer

| customer_id | full_name | email | city | signup_date |
|---|---|---|---|---|
| 1 | Ananya Sen | ananya.sen@example.in | Kolkata | 2025-01-14 |
| 2 | Rohan Verma | rohan.verma@example.in | Bengaluru | 2025-02-03 |
| 3 | Meera Nair | meera.nair@example.in | Chennai | 2025-02-19 |
| 4 | Kabir Malhotra | kabir.m@example.in | Mumbai | 2025-03-10 |
| 5 | Priya Deshmukh | priya.d@example.in | Pune | 2025-04-05 |

## Products

| product_id | product_name | category | price | stock_qty |
|---|---|---|---|---|
| 101 | Mechanical Keyboard | Electronics | 4499.00 | 18 |
| 102 | Wireless Mouse | Electronics | 1299.00 | 45 |
| 103 | Ergonomic Desk Chair | Furniture | 11999.00 | 7 |
| 104 | Stainless Steel Bottle | Kitchen | 699.00 | 80 |
| 105 | USB-C Hub 7-in-1 | Electronics | 2199.00 | 0 |
| 106 | Cotton Desk Mat | Accessories | 599.00 | 30 |

## Orders

| order_item_id | order_id | product_id | quantity | unit_price |
|---|---|---|---|---|
| 1 | 1001 | 101 | 1 | 4499.00 |
| 2 | 1001 | 102 | 1 | 1299.00 |
| 3 | 1002 | 104 | 2 | 699.00 |
| 4 | 1003 | 103 | 1 | 11999.00 |
| 5 | 1004 | 106 | 2 | 599.00 |
| 6 | 1006 | 102 | 1 | 1299.00 |
| 7 | 1006 | 106 | 1 | 599.00 |

## Delivery

| order_id | customer_id | order_date | status |
|---|---|---|---|
| 1001 | 1 | 2025-03-15 | Delivered |
| 1002 | 1 | 2025-04-12 | Shipped |
| 1003 | 2 | 2025-04-18 | Delivered |
| 1004 | 3 | 2025-04-22 | Pending |
| 1005 | 4 | 2025-05-01 | Cancelled |
| 1006 | 2 | 2025-05-09 | Delivered |

---

## Section 1: Beginner — Filtering, Sorting & Basic Projections (Q1–Q30)

1. Select all columns and rows from `customer`.
2. Retrieve `full_name` and `city` for all customers.
3. List all distinct cities from `customer`.
4. Find customers who live in `Kolkata`.
5. Find products in the `Electronics` category.
6. Retrieve products with `price` greater than `2000`.
7. Find products with `stock_qty` equal to `0`.
8. List customers who signed up on or after `2025-03-01`.
9. Retrieve all orders from `delivery` with status `Delivered`.
10. Find deliveries that are neither `Delivered` nor `Cancelled`.
11. List all products sorted by `price` from highest to lowest.
12. List all customers sorted alphabetically by `full_name`.
13. Retrieve top 3 most expensive products.
14. Find products whose `product_name` contains `Desk`.
15. Find customers whose `email` ends with `@example.in`.
16. Retrieve products with `price` between `600` and `2500` inclusive.
17. List all rows in `orders` where `quantity` is greater than `1`.
18. Find deliveries placed in April 2025 (`2025-04-01` to `2025-04-30`).
19. Retrieve `product_name` and compute a `line_value` column (`price * stock_qty`) for each product.
20. Find customers whose `customer_id` is in `(1, 3, 5)`.
21. Retrieve all `orders` rows sorted by `order_id` ascending, then `order_item_id` descending.
22. Find products in categories `Kitchen` or `Accessories`.
23. Retrieve `order_id`, `customer_id`, and `status` from `delivery` for orders placed before `2025-04-15`.
24. Find customers whose `full_name` starts with `R` or `P`.
25. Retrieve `product_id`, `product_name`, and `stock_qty` for products with `stock_qty` less than `20`.
26. List all `orders` items for `order_id = 1001`.
27. Retrieve `customer_id`, `full_name`, and `signup_date` ordered by `signup_date` oldest to newest.
28. Find deliveries where `status = 'Pending'`.
29. Retrieve `product_name` and `price` for products whose price differs from `unit_price` in any order (hint: compare against known values or check `price >= 1000`). Keep it direct: list products with `price` less than `1500`.
30. Retrieve the first 2 rows from `delivery` ordered by `order_date` ascending.

---

## Section 2: Intermediate — Aggregations, GROUP BY, HAVING & Joins (Q31–Q60)

31. Count the total number of customers.
32. Count how many products are in each `category`.
33. Calculate the average `price` of products in `Electronics`.
34. Find the maximum and minimum `price` across all products.
35. Calculate total `stock_qty` across all products.
36. Count deliveries by `status`.
37. Find categories that have at least `2` products.
38. Calculate total `quantity` sold per `product_id` from `orders`.
39. Calculate total revenue (`quantity * unit_price`) per `order_id` from `orders`.
40. Find `order_id` values whose total order value is greater than `3000`.
41. Join `delivery` and `customer` to show `order_id`, `full_name`, `city`, `order_date`, and `status`.
42. Join `orders` and `products` to show `order_id`, `product_name`, `quantity`, `unit_price`, and item subtotal (`quantity * unit_price`).
43. List all customers and any `order_id` they placed, including customers with no orders (`LEFT JOIN`).
44. Find customers who have placed **zero** orders.
45. List all products and total `quantity` ordered, including products never ordered (`LEFT JOIN`).
46. Find products that have **never** appeared in `orders`.
47. Calculate total spending per customer (`full_name`) across all their orders.
48. Find the city with the highest number of customers.
49. Count how many distinct customers placed at least one order.
50. Calculate average order value across all orders that appear in `orders`.
51. List `order_id`, `order_date`, `full_name`, and `status` for `Delivered` orders only.
52. Find total `quantity` sold per product `category`.
53. List customers from `Bengaluru` or `Mumbai` along with their order counts.
54. Find orders in `delivery` that have **no** matching rows in `orders` (such as cancelled or unbilled orders).
55. Calculate total revenue generated by `Electronics` products.
56. Find each customer's earliest and latest `order_date` from `delivery`.
57. Count how many items (`order_item_id` rows) belong to each `order_id`.
58. List `product_name` and total revenue for each product, ordered by revenue descending.
59. Find customers who have placed more than `1` order.
60. Show `full_name`, `order_id`, `order_date`, and total order amount for every order with items.

---

## Section 3: Advanced — Subqueries, CTEs & Data Logic (Q61–Q90)

61. Find the most expensive product(s) using a subquery.
62. Find products priced above the overall average product `price`.
63. Find products priced above the average `price` of their own `category` (correlated subquery).
64. Find customers whose total spend exceeds the average spend per ordering customer.
65. List products that have a higher `price` than every product in the `Kitchen` category.
66. Find customers who signed up before `Rohan Verma`.
67. Using a CTE, compute total revenue per `order_id` and return orders above `2000`.
68. Using a CTE, find each customer's total order count and total spend, including `0` for non-buyers.
69. Find the second-highest product `price` in `products`.
70. Find deliveries whose `order_date` is on or after the customer's `signup_date`.
71. Using `EXISTS`, list customers who have at least one `Delivered` order.
72. Using `NOT EXISTS`, list products that have never been ordered.
73. Compare `products.price` with `orders.unit_price` for every ordered item and return any rows where they differ.
74. Find the top-spending customer (`full_name` and total spend).
75. Using a CTE, calculate category-level revenue and inventory value (`price * stock_qty`) side by side.
76. Find orders whose total item quantity is greater than `2`.
77. List customers who placed an order in `April 2025` (`delivery.order_date`).
78. Find products with `stock_qty` lower than the total quantity of that product ever ordered.
79. Using a CTE, find the highest-value single `order_id` and its customer name.
80. List all cities and total revenue generated by customers living in each city (`0` if none).
81. Find orders where `status = 'Cancelled'` and verify whether any items exist in `orders` for them.
82. Calculate each customer's share (%) of total revenue across all orders.
83. Find products in categories where total `stock_qty` is greater than `30`.
84. Using a CTE, list customers who ordered more than one distinct `product_id` across all their orders.
85. Find the latest `order_date` in `delivery` and list the order(s) placed on that date.
86. For each `customer_id`, find the gap in days between their `signup_date` and their first `order_date` (for customers with orders).
87. List all `order_id` values present in `delivery` alongside a flag (`Has_Items` vs `No_Items`).
88. Find products whose `category` has fewer than `2` orders in `delivery` (via `orders` -> `delivery`).
89. Using two chained CTEs, compute order totals first, then customer totals, then filter customers spending `5000` or more.
90. Find customers who have **never** had a `Delivered` order.

---

## Section 4: Expert — Window Functions, Analytical Queries & Edge Cases (Q91–Q120)

91. Rank all products by `price` descending using `RANK()` and `DENSE_RANK()`.
92. Assign a sequential row number (`ROW_NUMBER()`) to each customer ordered by `signup_date`.
93. For each customer, order their deliveries chronologically (`ROW_NUMBER()` partitioned by `customer_id`, ordered by `order_date`).
94. Calculate a running total of `order_date` order counts or order revenue ordered by `order_date`.
95. For each product category, rank products by `price` descending (`DENSE_RANK()` partitioned by `category`).
96. Find the highest-priced product in each category using a window function (`ROW_NUMBER()` or `RANK()`).
97. For each customer's orders ordered by `order_date`, show the previous order's `order_date` using `LAG()`.
98. For each customer's orders ordered by `order_date`, show the next order's `order_date` using `LEAD()`.
99. Compute the difference in days between consecutive orders for each customer using `LAG()` and date subtraction.
100. Calculate each order item's share of its `order_id` total revenue using `SUM(quantity * unit_price) OVER (PARTITION BY order_id)`.
101. Calculate each product's share of total `stock_qty` across all products using a window `SUM()`.
102. Calculate each product's share of `stock_qty` within its own `category`.
103. Compute a 2-order moving average of order revenue ordered by `order_id`.
104. For each customer, find their first and last ordered `product_name` chronologically using `FIRST_VALUE()` and `LAST_VALUE()`.
105. Divide products into `3` price tiers (`NTILE(3)`) ordered by `price` ascending.
106. Identify customers in the top `50%` of spenders among ordering customers using `NTILE(2)` or `PERCENT_RANK()`.
107. Find cumulative revenue per customer across their orders ordered by `order_date`.
108. Detect out-of-sequence `order_id` vs `order_date` ordering by comparing `LAG(order_id)` against `order_id` when ordered by `order_date`.
109. For each `status` in `delivery`, compute each order's amount and the average order amount for that `status`.
110. Find products that contribute to the top 80% of total revenue (Pareto / cumulative revenue share).
111. Using a window function, flag each customer's **most recent** order (`order_date` descending).
112. Calculate the difference between each product's `price` and the average `price` of its `category` using a window `AVG()`.
113. For each `order_id`, list all `product_name` items concatenated into one string (e.g., `STRING_AGG` / `GROUP_CONCAT`).
114. Pivot delivery counts by `status` into columns (`Delivered`, `Shipped`, `Pending`, `Cancelled`) using conditional aggregation (`SUM(CASE WHEN ...)`).
115. Pivot customer spending by `category` (`Electronics`, `Furniture`, `Kitchen`, `Accessories`) using conditional aggregation.
116. Find pairs of customers who live in the same `city` (self-join on `customer` with `c1.customer_id < c2.customer_id`).
117. Find pairs of products that were ever ordered together in the same `order_id` (`o1.product_id < o2.product_id`).
118. Identify all `customer_id` values in `delivery` that do not exist in `customer` (referential integrity audit).
119. Identify all `product_id` values in `orders` that do not exist in `products` (referential integrity audit).
120. Build a complete executive summary query returning total customers, active buyers, total orders in `delivery`, delivered orders, and total realized revenue (`Delivered` orders only).

---

## Answer Key (Q1–Q120)

*(SQL is standard ANSI/PostgreSQL-style; date functions in Q86 and Q99 use standard date subtraction `date_a - date_b` or `JULIANDAY`/`DATEDIFF` equivalents depending on your SQL dialect.)*

### Section 1 Answers (Q1–Q30)

```sql
-- Q1
SELECT * FROM customer;

-- Q2
SELECT full_name, city FROM customer;

-- Q3
SELECT DISTINCT city FROM customer;

-- Q4
SELECT * FROM customer WHERE city = 'Kolkata';

-- Q5
SELECT * FROM products WHERE category = 'Electronics';

-- Q6
SELECT * FROM products WHERE price > 2000;

-- Q7
SELECT * FROM products WHERE stock_qty = 0;

-- Q8
SELECT * FROM customer WHERE signup_date >= '2025-03-01';

-- Q9
SELECT * FROM delivery WHERE status = 'Delivered';

-- Q10
SELECT * FROM delivery WHERE status NOT IN ('Delivered', 'Cancelled');

-- Q11
SELECT * FROM products ORDER BY price DESC;

-- Q12
SELECT * FROM customer ORDER BY full_name ASC;

-- Q13
SELECT * FROM products ORDER BY price DESC LIMIT 3;

-- Q14
SELECT * FROM products WHERE product_name LIKE '%Desk%';

-- Q15
SELECT * FROM customer WHERE email LIKE '%@example.in';

-- Q16
SELECT * FROM products WHERE price BETWEEN 600 AND 2500;

-- Q17
SELECT * FROM orders WHERE quantity > 1;

-- Q18
SELECT * FROM delivery WHERE order_date BETWEEN '2025-04-01' AND '2025-04-30';

-- Q19
SELECT product_name, price * stock_qty AS line_value FROM products;

-- Q20
SELECT * FROM customer WHERE customer_id IN (1, 3, 5);

-- Q21
SELECT * FROM orders ORDER BY order_id ASC, order_item_id DESC;

-- Q22
SELECT * FROM products WHERE category IN ('Kitchen', 'Accessories');

-- Q23
SELECT order_id, customer_id, status FROM delivery WHERE order_date < '2025-04-15';

-- Q24
SELECT * FROM customer WHERE full_name LIKE 'R%' OR full_name LIKE 'P%';

-- Q25
SELECT product_id, product_name, stock_qty FROM products WHERE stock_qty < 20;

-- Q26
SELECT * FROM orders WHERE order_id = 1001;

-- Q27
SELECT customer_id, full_name, signup_date FROM customer ORDER BY signup_date ASC;

-- Q28
SELECT * FROM delivery WHERE status = 'Pending';

-- Q29
SELECT product_name, price FROM products WHERE price < 1500;

-- Q30
SELECT * FROM delivery ORDER BY order_date ASC LIMIT 2;

```

### Section 2 Answers (Q31–Q60)

```sql
-- Q31
SELECT COUNT(*) AS total_customers FROM customer;

-- Q32
SELECT category, COUNT(*) AS product_count FROM products GROUP BY category;

-- Q33
SELECT AVG(price) AS avg_electronics_price FROM products WHERE category = 'Electronics';

-- Q34
SELECT MAX(price) AS max_price, MIN(price) AS min_price FROM products;

-- Q35
SELECT SUM(stock_qty) AS total_stock FROM products;

-- Q36
SELECT status, COUNT(*) AS order_count FROM delivery GROUP BY status;

-- Q37
SELECT category, COUNT(*) AS product_count
FROM products
GROUP BY category
HAVING COUNT(*) >= 2;

-- Q38
SELECT product_id, SUM(quantity) AS total_qty_sold
FROM orders
GROUP BY product_id;

-- Q39
SELECT order_id, SUM(quantity * unit_price) AS order_total
FROM orders
GROUP BY order_id;

-- Q40
SELECT order_id, SUM(quantity * unit_price) AS order_total
FROM orders
GROUP BY order_id
HAVING SUM(quantity * unit_price) > 3000;

-- Q41
SELECT d.order_id, c.full_name, c.city, d.order_date, d.status
FROM delivery d
JOIN customer c ON d.customer_id = c.customer_id;

-- Q42
SELECT o.order_id, p.product_name, o.quantity, o.unit_price, (o.quantity * o.unit_price) AS item_subtotal
FROM orders o
JOIN products p ON o.product_id = p.product_id;

-- Q43
SELECT c.customer_id, c.full_name, d.order_id
FROM customer c
LEFT JOIN delivery d ON c.customer_id = d.customer_id;

-- Q44
SELECT c.*
FROM customer c
LEFT JOIN delivery d ON c.customer_id = d.customer_id
WHERE d.order_id IS NULL;

-- Q45
SELECT p.product_id, p.product_name, COALESCE(SUM(o.quantity), 0) AS total_qty_ordered
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name;

-- Q46
SELECT p.*
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
WHERE o.order_item_id IS NULL;

-- Q47
SELECT c.customer_id, c.full_name, COALESCE(SUM(o.quantity * o.unit_price), 0) AS total_spend
FROM customer c
LEFT JOIN delivery d ON c.customer_id = d.customer_id
LEFT JOIN orders o ON d.order_id = o.order_id
GROUP BY c.customer_id, c.full_name;

-- Q48
SELECT city, COUNT(*) AS customer_count
FROM customer
GROUP BY city
ORDER BY customer_count DESC
LIMIT 1;

-- Q49
SELECT COUNT(DISTINCT customer_id) AS active_customers FROM delivery;

-- Q50
SELECT AVG(order_total) AS avg_order_value
FROM (
  SELECT order_id, SUM(quantity * unit_price) AS order_total
  FROM orders
  GROUP BY order_id
) t;

-- Q51
SELECT d.order_id, d.order_date, c.full_name, d.status
FROM delivery d
JOIN customer c ON d.customer_id = c.customer_id
WHERE d.status = 'Delivered';

-- Q52
SELECT p.category, COALESCE(SUM(o.quantity), 0) AS total_qty_sold
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category;

-- Q53
SELECT c.customer_id, c.full_name, c.city, COUNT(d.order_id) AS order_count
FROM customer c
LEFT JOIN delivery d ON c.customer_id = d.customer_id
WHERE c.city IN ('Bengaluru', 'Mumbai')
GROUP BY c.customer_id, c.full_name, c.city;

-- Q54
SELECT d.*
FROM delivery d
LEFT JOIN orders o ON d.order_id = o.order_id
WHERE o.order_item_id IS NULL;

-- Q55
SELECT SUM(o.quantity * o.unit_price) AS electronics_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
WHERE p.category = 'Electronics';

-- Q56
SELECT customer_id, MIN(order_date) AS first_order_date, MAX(order_date) AS last_order_date
FROM delivery
GROUP BY customer_id;

-- Q57
SELECT order_id, COUNT(*) AS item_count
FROM orders
GROUP BY order_id;

-- Q58
SELECT p.product_name, COALESCE(SUM(o.quantity * o.unit_price), 0) AS revenue
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC;

-- Q59
SELECT customer_id, COUNT(*) AS order_count
FROM delivery
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Q60
SELECT c.full_name, d.order_id, d.order_date, SUM(o.quantity * o.unit_price) AS order_total
FROM delivery d
JOIN customer c ON d.customer_id = c.customer_id
JOIN orders o ON d.order_id = o.order_id
GROUP BY c.full_name, d.order_id, d.order_date;

```

### Section 3 Answers (Q61–Q90)

```sql
-- Q61
SELECT * FROM products
WHERE price = (SELECT MAX(price) FROM products);

-- Q62
SELECT * FROM products
WHERE price > (SELECT AVG(price) FROM products);

-- Q63
SELECT p.*
FROM products p
WHERE p.price > (
  SELECT AVG(p2.price)
  FROM products p2
  WHERE p2.category = p.category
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

-- Q65
SELECT * FROM products
WHERE price > ALL (SELECT price FROM products WHERE category = 'Kitchen');

-- Q66
SELECT * FROM customer
WHERE signup_date < (SELECT signup_date FROM customer WHERE full_name = 'Rohan Verma');

-- Q67
WITH order_totals AS (
  SELECT order_id, SUM(quantity * unit_price) AS total_amount
  FROM orders
  GROUP BY order_id
)
SELECT * FROM order_totals WHERE total_amount > 2000;

-- Q68
WITH order_totals AS (
  SELECT order_id, SUM(quantity * unit_price) AS order_amount
  FROM orders
  GROUP BY order_id
)
SELECT c.customer_id, c.full_name,
       COUNT(d.order_id) AS order_count,
       COALESCE(SUM(ot.order_amount), 0) AS total_spend
FROM customer c
LEFT JOIN delivery d ON c.customer_id = d.customer_id
LEFT JOIN order_totals ot ON d.order_id = ot.order_id
GROUP BY c.customer_id, c.full_name;

-- Q69
SELECT MAX(price) AS second_highest_price
FROM products
WHERE price < (SELECT MAX(price) FROM products);

-- Q70
SELECT d.*
FROM delivery d
JOIN customer c ON d.customer_id = c.customer_id
WHERE d.order_date >= c.signup_date;

-- Q71
SELECT c.*
FROM customer c
WHERE EXISTS (
  SELECT 1 FROM delivery d
  WHERE d.customer_id = c.customer_id AND d.status = 'Delivered'
);

-- Q72
SELECT p.*
FROM products p
WHERE NOT EXISTS (
  SELECT 1 FROM orders o WHERE o.product_id = p.product_id
);

-- Q73
SELECT o.*, p.price AS catalog_price
FROM orders o
JOIN products p ON o.product_id = p.product_id
WHERE o.unit_price <> p.price;

-- Q74
SELECT c.full_name, SUM(o.quantity * o.unit_price) AS total_spend
FROM customer c
JOIN delivery d ON c.customer_id = d.customer_id
JOIN orders o ON d.order_id = o.order_id
GROUP BY c.customer_id, c.full_name
ORDER BY total_spend DESC
LIMIT 1;

-- Q75
WITH rev AS (
  SELECT p.category, SUM(o.quantity * o.unit_price) AS revenue
  FROM orders o
  JOIN products p ON o.product_id = p.product_id
  GROUP BY p.category
),
inv AS (
  SELECT category, SUM(price * stock_qty) AS inventory_value
  FROM products
  GROUP BY category
)
SELECT inv.category, COALESCE(rev.revenue, 0) AS revenue, inv.inventory_value
FROM inv
LEFT JOIN rev ON inv.category = rev.category;

-- Q76
SELECT order_id, SUM(quantity) AS total_qty
FROM orders
GROUP BY order_id
HAVING SUM(quantity) > 2;

-- Q77
SELECT DISTINCT c.*
FROM customer c
JOIN delivery d ON c.customer_id = d.customer_id
WHERE d.order_date >= '2025-04-01' AND d.order_date < '2025-05-01';

-- Q78
SELECT p.product_id, p.product_name, p.stock_qty, SUM(o.quantity) AS total_ordered
FROM products p
JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name, p.stock_qty
HAVING p.stock_qty < SUM(o.quantity);

-- Q79
WITH order_totals AS (
  SELECT order_id, SUM(quantity * unit_price) AS total_amount
  FROM orders
  GROUP BY order_id
)
SELECT ot.order_id, c.full_name, ot.total_amount
FROM order_totals ot
JOIN delivery d ON ot.order_id = d.order_id
JOIN customer c ON d.customer_id = c.customer_id
ORDER BY ot.total_amount DESC
LIMIT 1;

-- Q80
SELECT c.city, COALESCE(SUM(o.quantity * o.unit_price), 0) AS city_revenue
FROM customer c
LEFT JOIN delivery d ON c.customer_id = d.customer_id
LEFT JOIN orders o ON d.order_id = o.order_id
GROUP BY c.city;

-- Q81
SELECT d.order_id, d.status, COUNT(o.order_item_id) AS item_rows
FROM delivery d
LEFT JOIN orders o ON d.order_id = o.order_id
WHERE d.status = 'Cancelled'
GROUP BY d.order_id, d.status;

-- Q82
WITH customer_spend AS (
  SELECT d.customer_id, SUM(o.quantity * o.unit_price) AS spend
  FROM delivery d
  JOIN orders o ON d.order_id = o.order_id
  GROUP BY d.customer_id
)
SELECT c.full_name, cs.spend,
       ROUND(100.0 * cs.spend / SUM(cs.spend) OVER (), 2) AS pct_share
FROM customer_spend cs
JOIN customer c ON cs.customer_id = c.customer_id;

-- Q83
SELECT * FROM products
WHERE category IN (
  SELECT category FROM products GROUP BY category HAVING SUM(stock_qty) > 30
);

-- Q84
WITH customer_products AS (
  SELECT d.customer_id, COUNT(DISTINCT o.product_id) AS distinct_products
  FROM delivery d
  JOIN orders o ON d.order_id = o.order_id
  GROUP BY d.customer_id
)
SELECT c.full_name, cp.distinct_products
FROM customer_products cp
JOIN customer c ON cp.customer_id = c.customer_id
WHERE cp.distinct_products > 1;

-- Q85
SELECT * FROM delivery
WHERE order_date = (SELECT MAX(order_date) FROM delivery);

-- Q86
SELECT c.customer_id, c.full_name, c.signup_date, MIN(d.order_date) AS first_order_date,
       (MIN(d.order_date) - c.signup_date) AS days_to_first_order
FROM customer c
JOIN delivery d ON c.customer_id = d.customer_id
GROUP BY c.customer_id, c.full_name, c.signup_date;

-- Q87
SELECT DISTINCT d.order_id,
       CASE WHEN o.order_item_id IS NOT NULL THEN 'Has_Items' ELSE 'No_Items' END AS item_status
FROM delivery d
LEFT JOIN orders o ON d.order_id = o.order_id;

-- Q88
SELECT p.category, COUNT(DISTINCT d.order_id) AS order_count
FROM products p
LEFT JOIN orders o ON p.product_id = o.product_id
LEFT JOIN delivery d ON o.order_id = d.order_id
GROUP BY p.category
HAVING COUNT(DISTINCT d.order_id) < 2;

-- Q89
WITH order_totals AS (
  SELECT order_id, SUM(quantity * unit_price) AS order_amount
  FROM orders
  GROUP BY order_id
),
customer_totals AS (
  SELECT d.customer_id, SUM(ot.order_amount) AS total_spend
  FROM delivery d
  JOIN order_totals ot ON d.order_id = ot.order_id
  GROUP BY d.customer_id
)
SELECT c.full_name, ct.total_spend
FROM customer_totals ct
JOIN customer c ON ct.customer_id = c.customer_id
WHERE ct.total_spend >= 5000;

-- Q90
SELECT c.*
FROM customer c
WHERE NOT EXISTS (
  SELECT 1 FROM delivery d
  WHERE d.customer_id = c.customer_id AND d.status = 'Delivered'
);

```

### Section 4 Answers (Q91–Q120)

```sql
-- Q91
SELECT product_name, price,
       RANK() OVER (ORDER BY price DESC) AS price_rank,
       DENSE_RANK() OVER (ORDER BY price DESC) AS price_dense_rank
FROM products;

-- Q92
SELECT customer_id, full_name, signup_date,
       ROW_NUMBER() OVER (ORDER BY signup_date ASC, customer_id ASC) AS signup_seq
FROM customer;

-- Q93
SELECT customer_id, order_id, order_date, status,
       ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date ASC, order_id ASC) AS customer_order_num
FROM delivery;

-- Q94
WITH order_totals AS (
  SELECT d.order_id, d.order_date, SUM(o.quantity * o.unit_price) AS order_amount
  FROM delivery d
  JOIN orders o ON d.order_id = o.order_id
  GROUP BY d.order_id, d.order_date
)
SELECT order_id, order_date, order_amount,
       SUM(order_amount) OVER (ORDER BY order_date ASC, order_id ASC) AS running_revenue
FROM order_totals;

-- Q95
SELECT category, product_name, price,
       DENSE_RANK() OVER (PARTITION BY category ORDER BY price DESC) AS cat_price_rank
FROM products;

-- Q96
WITH ranked AS (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY category ORDER BY price DESC, product_id ASC) AS rn
  FROM products
)
SELECT product_id, product_name, category, price
FROM ranked
WHERE rn = 1;

-- Q97
SELECT customer_id, order_id, order_date,
       LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date ASC, order_id ASC) AS prev_order_date
FROM delivery;

-- Q98
SELECT customer_id, order_id, order_date,
       LEAD(order_date) OVER (PARTITION BY customer_id ORDER BY order_date ASC, order_id ASC) AS next_order_date
FROM delivery;

-- Q99
WITH seq AS (
  SELECT customer_id, order_id, order_date,
         LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date ASC, order_id ASC) AS prev_order_date
  FROM delivery
)
SELECT customer_id, order_id, order_date, prev_order_date,
       (order_date - prev_order_date) AS days_since_prev_order
FROM seq;

-- Q100
SELECT order_id, order_item_id, product_id, (quantity * unit_price) AS line_total,
       ROUND(100.0 * (quantity * unit_price) / SUM(quantity * unit_price) OVER (PARTITION BY order_id), 2) AS pct_of_order
FROM orders;

-- Q101
SELECT product_id, product_name, stock_qty,
       ROUND(100.0 * stock_qty / SUM(stock_qty) OVER (), 2) AS pct_total_stock
FROM products;

-- Q102
SELECT product_id, product_name, category, stock_qty,
       ROUND(100.0 * stock_qty / SUM(stock_qty) OVER (PARTITION BY category), 2) AS pct_category_stock
FROM products;

-- Q103
WITH order_totals AS (
  SELECT order_id, SUM(quantity * unit_price) AS order_amount
  FROM orders
  GROUP BY order_id
)
SELECT order_id, order_amount,
       AVG(order_amount) OVER (ORDER BY order_id ASC ROWS BETWEEN 1 PRECEDING AND CURRENT ROW) AS moving_avg_2_orders
FROM order_totals;

-- Q104
WITH cust_items AS (
  SELECT d.customer_id, p.product_name, d.order_date, o.order_item_id
  FROM delivery d
  JOIN orders o ON d.order_id = o.order_id
  JOIN products p ON o.product_id = p.product_id
)
SELECT DISTINCT customer_id,
       FIRST_VALUE(product_name) OVER (PARTITION BY customer_id ORDER BY order_date ASC, order_item_id ASC) AS first_product,
       LAST_VALUE(product_name) OVER (PARTITION BY customer_id ORDER BY order_date ASC, order_item_id ASC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS last_product
FROM cust_items;

-- Q105
SELECT product_id, product_name, price,
       NTILE(3) OVER (ORDER BY price ASC, product_id ASC) AS price_tier
FROM products;

-- Q106
WITH cust_spend AS (
  SELECT d.customer_id, SUM(o.quantity * o.unit_price) AS spend
  FROM delivery d
  JOIN orders o ON d.order_id = o.order_id
  GROUP BY d.customer_id
)
SELECT customer_id, spend,
       NTILE(2) OVER (ORDER BY spend DESC) AS spend_half
FROM cust_spend;

-- Q107
WITH cust_orders AS (
  SELECT d.customer_id, d.order_id, d.order_date, SUM(o.quantity * o.unit_price) AS order_amount
  FROM delivery d
  JOIN orders o ON d.order_id = o.order_id
  GROUP BY d.customer_id, d.order_id, d.order_date
)
SELECT customer_id, order_id, order_date, order_amount,
       SUM(order_amount) OVER (PARTITION BY customer_id ORDER BY order_date ASC, order_id ASC) AS cum_customer_spend
FROM cust_orders;

-- Q108
SELECT order_id, order_date,
       LAG(order_id) OVER (ORDER BY order_date ASC, order_id ASC) AS prev_order_id,
       CASE WHEN LAG(order_id) OVER (ORDER BY order_date ASC, order_id ASC) > order_id THEN 'Out_Of_Sequence' ELSE 'Normal' END AS seq_check
FROM delivery;

-- Q109
WITH order_totals AS (
  SELECT d.order_id, d.status, SUM(o.quantity * o.unit_price) AS order_amount
  FROM delivery d
  JOIN orders o ON d.order_id = o.order_id
  GROUP BY d.order_id, d.status
)
SELECT order_id, status, order_amount,
       AVG(order_amount) OVER (PARTITION BY status) AS avg_amount_for_status
FROM order_totals;

-- Q110
WITH prod_rev AS (
  SELECT p.product_id, p.product_name, COALESCE(SUM(o.quantity * o.unit_price), 0) AS revenue
  FROM products p
  LEFT JOIN orders o ON p.product_id = o.product_id
  GROUP BY p.product_id, p.product_name
),
cum_share AS (
  SELECT product_id, product_name, revenue,
         SUM(revenue) OVER (ORDER BY revenue DESC, product_id ASC) * 1.0 / SUM(revenue) OVER () AS cum_pct
  FROM prod_rev
)
SELECT product_id, product_name, revenue, ROUND(cum_pct * 100, 2) AS cum_pct_of_total
FROM cum_share
WHERE cum_pct <= 0.85;

-- Q111
WITH ranked_orders AS (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date DESC, order_id DESC) AS rn
  FROM delivery
)
SELECT order_id, customer_id, order_date, status,
       CASE WHEN rn = 1 THEN 'Latest' ELSE 'Earlier' END AS recency_flag
FROM ranked_orders;

-- Q112
SELECT product_id, product_name, category, price,
       AVG(price) OVER (PARTITION BY category) AS category_avg_price,
       price - AVG(price) OVER (PARTITION BY category) AS diff_from_cat_avg
FROM products;

-- Q113
SELECT o.order_id, STRING_AGG(p.product_name, ', ' ORDER BY o.order_item_id) AS items_list
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY o.order_id;

-- Q114
SELECT
  SUM(CASE WHEN status = 'Delivered' THEN 1 ELSE 0 END) AS delivered_cnt,
  SUM(CASE WHEN status = 'Shipped' THEN 1 ELSE 0 END) AS shipped_cnt,
  SUM(CASE WHEN status = 'Pending' THEN 1 ELSE 0 END) AS pending_cnt,
  SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_cnt
FROM delivery;

-- Q115
SELECT c.customer_id, c.full_name,
  COALESCE(SUM(CASE WHEN p.category = 'Electronics' THEN o.quantity * o.unit_price END), 0) AS electronics_spend,
  COALESCE(SUM(CASE WHEN p.category = 'Furniture' THEN o.quantity * o.unit_price END), 0) AS furniture_spend,
  COALESCE(SUM(CASE WHEN p.category = 'Kitchen' THEN o.quantity * o.unit_price END), 0) AS kitchen_spend,
  COALESCE(SUM(CASE WHEN p.category = 'Accessories' THEN o.quantity * o.unit_price END), 0) AS accessories_spend
FROM customer c
LEFT JOIN delivery d ON c.customer_id = d.customer_id
LEFT JOIN orders o ON d.order_id = o.order_id
LEFT JOIN products p ON o.product_id = p.product_id
GROUP BY c.customer_id, c.full_name;

-- Q116
SELECT c1.city, c1.full_name AS customer_1, c2.full_name AS customer_2
FROM customer c1
JOIN customer c2 ON c1.city = c2.city AND c1.customer_id < c2.customer_id;

-- Q117
SELECT DISTINCT o1.order_id, p1.product_name AS product_1, p2.product_name AS product_2
FROM orders o1
JOIN orders o2 ON o1.order_id = o2.order_id AND o1.product_id < o2.product_id
JOIN products p1 ON o1.product_id = p1.product_id
JOIN products p2 ON o2.product_id = p2.product_id;

-- Q118
SELECT DISTINCT d.customer_id
FROM delivery d
LEFT JOIN customer c ON d.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- Q119
SELECT DISTINCT o.product_id
FROM orders o
LEFT JOIN products p ON o.product_id = p.product_id
WHERE p.product_id IS NULL;

-- Q120
SELECT
  (SELECT COUNT(*) FROM customer) AS total_customers,
  (SELECT COUNT(DISTINCT customer_id) FROM delivery) AS active_buyers,
  (SELECT COUNT(*) FROM delivery) AS total_orders,
  (SELECT COUNT(*) FROM delivery WHERE status = 'Delivered') AS delivered_orders,
  (SELECT COALESCE(SUM(o.quantity * o.unit_price), 0)
   FROM orders o
   JOIN delivery d ON o.order_id = d.order_id
   WHERE d.status = 'Delivered') AS realized_revenue;

```
