CREATE DATABASE SALE_VOLUME;
CREATE SCHEMA SV;
CREATE TABLE SV.Products(
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL
);

CREATE TABLE SV.Orders(
    order_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    total_price INT NOT NULL
);

INSERT INTO SV.Products (product_name, category)
VALUES ('Laptop Dell','Electronics'),
       ('Iphone 15','Electronics'),
       ('Bàn học gỗ','Furniture'),
       ('Ghế xoay','Furniture');

INSERT INTO SV.Orders(product_id, quantity, total_price)
VALUES ('1','2','2200'),
       ('2','3','3300'),
       ('3','5','2500'),
       ('4','4','1600'),
       ('1','1','1100');
SELECT * FROM SV.Products;
SELECT * FROM SV.Orders;

SELECT p.product_name,  SUM(sv.total_price) as total_sales, SUM(sv.quantity) as total_quantity
FROM SV.Orders sv
INNER JOIN SV.Products p ON sv.product_id = p.product_id
GROUP BY p.product_name


---2. Chỉ hiển thị những nhóm có tổng doanh thu lớn hơn 2000
HAVING SUM(sv.total_price) > 2000

--- 3. Sắp xếp kết quả theo tổng doanh thu giảm dần
ORDER BY SUM(sv.total_price) DESC;

