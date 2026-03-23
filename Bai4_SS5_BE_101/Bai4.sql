CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    total_amount NUMERIC(10,2)
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_name VARCHAR(100),
    quantity INT,
    price NUMERIC(10,2)
);

INSERT INTO customers (customer_name, city) VALUES
('Nguyễn Văn A', 'Hà Nội'),
('Trần Thị B', 'Hồ Chí Minh'),
('Lê Văn C', 'Đà Nẵng'),
('Phạm Thị D', 'Hà Nội');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-10-15', 25000.00),  
(2, '2025-11-02', 15000.00),  
(3, '2025-11-20', 3000.00),   
(1, '2025-12-05', 1200.00),   
(3, '2026-01-10', 800.00);    

INSERT INTO order_items (order_id, product_name, quantity, price) VALUES
(1, 'Laptop', 1, 25000.00),                 
(2, 'Bàn phím cơ', 12, 1250.00),           
(3, 'Màn hình Dell', 1, 3000.00),          
(4, 'Chuột không dây', 2, 600.00),         
(5, 'Lót chuột', 5, 100.00),              
(5, 'Cáp mạng', 6, 50.00);                 

--ALIAS
SELECT 
    c.customer_name AS "Tên khách", 
    o.order_date AS "Ngày đặt hàng", 
    o.total_amount AS "Tổng tiền"
FROM orders AS o
JOIN customers AS c ON o.customer_id = c.customer_id;

--Aggregate Functions:
SELECT 
    SUM(total_amount) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS avg_order_value,
    MAX(total_amount) AS max_order_value,
    MIN(total_amount) AS min_order_value,
    COUNT(order_id) AS total_orders
FROM orders;

--GROUP BY / HAVING:
SELECT 
    c.city, 
    SUM(o.total_amount) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city
HAVING SUM(o.total_amount) > 10000
ORDER BY total_revenue DESC;

--JOIN:
SELECT 
    c.customer_name AS "Tên khách hàng",
    o.order_date AS "Ngày đặt hàng",
    oi.product_name AS "Tên sản phẩm",
    oi.quantity AS "Số lượng",
    oi.price AS "Đơn giá"
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
ORDER BY o.order_date DESC;

--Subquery
SELECT 
    c.customer_name, 
    SUM(o.total_amount) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.total_amount) = (
    SELECT MAX(revenue)
    FROM (
        SELECT SUM(total_amount) AS revenue
        FROM orders
        GROUP BY customer_id
    ) AS customer_revenue
);

--UNION và INTERSECT:
SELECT city 
FROM customers
UNION
SELECT c.city 
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;


SELECT city 
FROM customers
INTERSECT
SELECT c.city 
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;


