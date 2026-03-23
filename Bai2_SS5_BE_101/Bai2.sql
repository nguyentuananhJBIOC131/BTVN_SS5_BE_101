create table products (
    product_id int primary key,
    product_name varchar(100),
    category varchar(50)
);


create table orders (
    order_id int primary key,
    product_id int,
    quantity int,
    total_price numeric, 
    foreign key (product_id) references products(product_id)
);


insert into products (product_id, product_name, category) values
(1, 'Laptop Dell', 'Electronics'),
(2, 'IPhone 15', 'Electronics'),
(3, 'Bàn học gỗ', 'Furniture'),
(4, 'Ghế xoay', 'Furniture');


insert into orders (order_id, product_id, quantity, total_price) VALUES
(101, 1, 2, 2200),
(102, 2, 3, 3300),
(103, 3, 5, 2500),
(104, 4, 4, 1600),
(105, 1, 1, 1100);

--Viết truy vấn con (Subquery) để tìm sản phẩm có doanh thu cao nhất trong bảng orders
--Hiển thị: product_name, total_revenue

SELECT p.product_name, SUM(o.total_price) AS total_revenue
FROM products p JOIN orders o ON p.product_id = o.product_id
GROUP BY p.product_name
HAVING SUM(o.total_price) = (
    SELECT SUM(total_price)
    FROM orders
    GROUP BY product_id
    ORDER BY SUM(total_price) DESC
    LIMIT 1
);
 --Viết truy vấn hiển thị tổng doanh thu theo từng nhóm category (dùng JOIN + GROUP BY)
SELECT p.category,  SUM(o.total_price) AS total_category_revenue
FROM products AS p
JOIN orders AS o ON p.product_id = o.product_id
GROUP BY p.category
ORDER BY total_category_revenue DESC;

--Dùng INTERSECT để tìm ra nhóm category có sản phẩm bán chạy nhất (ở câu 1) cũng nằm trong danh sách nhóm có tổng doanh thu lớn hơn 3000
(
    SELECT p.category
    FROM products p
    JOIN orders o ON p.product_id = o.product_id
    GROUP BY p.product_id, p.category
    ORDER BY SUM(o.quantity) DESC
    LIMIT 1
)
INTERSECT
(
    SELECT p.category
    FROM products p
    JOIN orders o ON p.product_id = o.product_id
    GROUP BY p.category
    HAVING SUM(o.total_price) > 3000
);