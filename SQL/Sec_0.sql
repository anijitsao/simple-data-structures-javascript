-- Table Creation
DROP TABLE IF EXISTS customer;

CREATE TABLE customer(
  customer_id SERIAL,
  full_name VARCHAR(255),
  email VARCHAR(100),
  city VARCHAR(80),
  signup_date DATE,
  PRIMARY KEY(customer_id)
);

-- Inserting Data
INSERT INTO customer(full_name, email, city, signup_date) VALUES('Ananya Sen', 'ananya.sen@example.in', 'Kolkata', '2025-01-14');
INSERT INTO customer(full_name, email, city, signup_date) VALUES('Rohan Verma', 'rohan.verma@example.in', 'Bengaluru', '2025-02-03');
INSERT INTO customer(full_name, email, city, signup_date) VALUES('Meera Nair', 'meera.nair@example.in', 'Chennai', '2025-02-19');
INSERT INTO customer(full_name, email, city, signup_date) VALUES('Kabir Malhotra', 'kabir.m@example.in', 'Mumbai', '2025-03-25');
INSERT INTO customer(full_name, email, city, signup_date) VALUES('Priya Deshmukh ', 'priya.d@example.in', 'Pune', '2025-04-05');


-- Table Creation products
DROP TABLE IF EXISTS products;

CREATE TABLE products(
  product_id SERIAL,
  product_name VARCHAR(150),
  category VARCHAR(30),
  price NUMERIC(10, 2),
  stock_qty INTEGER,
  PRIMARY KEY(product_id)
);

-- Inserting Data
INSERT INTO products(product_id, product_name, category, price, stock_qty) VALUES(101, 'Mechanical Keyboard', 'Electronics', 4499.00, 18);
INSERT INTO products(product_id, product_name, category, price, stock_qty) VALUES(102, 'Wireless Mouse', 'Electronics', 1299.00, 45);
INSERT INTO products(product_id, product_name, category, price, stock_qty) VALUES(103, 'Ergonomic Desk Chair', 'Furniture', 11999.00, 7);
INSERT INTO products(product_id, product_name, category, price, stock_qty) VALUES(104, 'Stainless Steel Bottle', 'Kitchen', 699.00, 80);
INSERT INTO products(product_id, product_name, category, price, stock_qty) VALUES(105, 'USB-C Hub 7-in-1', 'Electronics', 2199.00, 0);
INSERT INTO products(product_id, product_name, category, price, stock_qty) VALUES(106, 'Cotton Desk Mat', 'Accessories', 599.00, 30);


-- Table Creation orders
DROP TABLE IF EXISTS orders;

CREATE TABLE orders(
  order_item_id SERIAL,
  order_id INTEGER,
  product_id INTEGER,
  quantity INTEGER,
  unit_price NUMERIC(10, 2),
  PRIMARY KEY(order_item_id)
);

ALTER TABLE orders ADD CONSTRAINT fk_orders_products
  FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE;

-- Inserting Data
INSERT INTO orders(order_id, product_id, quantity, unit_price) VALUES(1001, 101, 1, 4499.00);
INSERT INTO orders(order_id, product_id, quantity, unit_price) VALUES(1001, 102, 1, 1299.00);
INSERT INTO orders(order_id, product_id, quantity, unit_price) VALUES(1002, 104, 2, 699.00);
INSERT INTO orders(order_id, product_id, quantity, unit_price) VALUES(1003, 103, 1, 11999.00);
INSERT INTO orders(order_id, product_id, quantity, unit_price) VALUES(1004, 106, 2, 599.00);
INSERT INTO orders(order_id, product_id, quantity, unit_price) VALUES(1006, 102, 1, 1299.00);
INSERT INTO orders(order_id, product_id, quantity, unit_price) VALUES(1006, 106, 1, 599.00);


-- Table Creation delivery
DROP TABLE IF EXISTS delivery;

CREATE TABLE delivery(
  order_id INTEGER,
  customer_id INTEGER,
  order_date DATE,
  status VARCHAR(20),
  PRIMARY KEY(order_id, customer_id)
);

ALTER TABLE delivery ADD CONSTRAINT fk_delivery_customer
  FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON DELETE CASCADE;

-- Inserting Data
INSERT INTO delivery(order_id, customer_id, order_date, status) VALUES(1001, 1, '2025-03-15', 'Delivered');
INSERT INTO delivery(order_id, customer_id, order_date, status) VALUES(1002, 1, '2025-04-12', 'Shipped');
INSERT INTO delivery(order_id, customer_id, order_date, status) VALUES(1003, 2, '2025-04-18', 'Delivered');
INSERT INTO delivery(order_id, customer_id, order_date, status) VALUES(1004, 3, '2025-04-22', 'Pending');
INSERT INTO delivery(order_id, customer_id, order_date, status) VALUES(1005, 4, '2025-05-01', 'Cancelled');
INSERT INTO delivery(order_id, customer_id, order_date, status) VALUES(1006, 2, '2025-05-09', 'Delivered');
