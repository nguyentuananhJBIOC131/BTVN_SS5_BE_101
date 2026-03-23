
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

--Viết truy vấn hiển thị tổng doanh thu (SUM(total_price)) và số lượng sản phẩm bán được (SUM(quantity)) cho từng nhóm danh mục (category)
SELECT p.category, SUM(o.total_price) AS total_sales, SUM(o.quantity) AS total_quantity
FROM products p JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category;

--Chỉ hiển thị những nhóm có tổng doanh thu lớn hơn 2000
SELECT p.category, SUM(o.total_price) AS total_sales, SUM(o.quantity) AS total_quantity
FROM products p JOIN orders o ON p.product_id = o.product_id
GROUP BY p.category
HAVING SUM(o.total_price) > 2000;

--Sắp xếp kết quả theo tổng doanh thu giảm dần

SELECT 
    p.category,
    SUM(o.total_price) AS total_sales,
    SUM(o.quantity) AS total_quantity
FROM 
    products p
JOIN 
    orders o ON p.product_id = o.product_id
GROUP BY 
    p.category
HAVING 
    SUM(o.total_price) > 2000
ORDER BY 
    total_sales DESC;