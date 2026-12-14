TASK 3: SQL for Data Analysis

CREATE TABLE customers (customer_id INT, name VARCHAR(50), city VARCHAR(50));
CREATE TABLE orders (order_id INT, customer_id INT, amount INT, order_date DATE);

INSERT INTO customers VALUES (1, 'Ramalaxmi', 'Bengaluru'), (2, 'Manisri', 'Hyderabad'), (3, 'Ramu', 'Chennai');
INSERT INTO orders VALUES (101, 1, 500, '2026-01-01'), (102, 1, 1000, '2026-01-02'), (103, 2, 700, '2026-01-03');

SELECT * FROM customers WHERE city = 'Bengaluru' ORDER BY name;

SELECT customer_id, SUM(amount) AS total, AVG(amount) AS avg_amount FROM orders GROUP BY customer_id;

SELECT c.name, o.amount FROM customers c INNER JOIN orders o ON c.customer_id = o.customer_id;

SELECT c.name, o.amount FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id;

SELECT name FROM customers WHERE customer_id IN (SELECT customer_id FROM orders WHERE amount > 600);

CREATE VIEW customer_total AS SELECT customer_id, SUM(amount) AS total FROM orders GROUP BY customer_id;

CREATE INDEX idx_customer ON orders(customer_id);

SELECT * FROM customer_total;
