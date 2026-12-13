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
