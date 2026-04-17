CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers VALUES
(1, 'Ali', 'Tashkent'),
(2, 'Vali', 'Samarkand'),
(3, 'Hasan', 'Bukhara');

INSERT INTO orders VALUES
(1, 1, '2024-01-10', 200),
(2, 1, '2024-01-12', 150),
(3, 2, '2024-01-15', 300),
(4, 3, '2024-01-20', 100);

SELECT c.name,
       c.city,
       COUNT(o.order_id) AS total_orders,
       SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.name, c.city
ORDER BY total_spent DESC;
