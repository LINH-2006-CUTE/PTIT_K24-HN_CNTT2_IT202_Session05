CREATE DATABASE product_db;
USE product_db;

CREATE TABLE products_session05 (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT,
    status VARCHAR(20) -- ACTIVE, INACTIVE
);

INSERT INTO products_session05 (product_name, category, price, stock, status) VALUES
('Laptop', 'Electronics', 1500, 10, 'ACTIVE'),
('Mouse', 'Accessories', 20, 100, 'ACTIVE'),
('Keyboard', 'Accessories', 50, 50, 'ACTIVE'),
('Monitor', 'Electronics', 300, 20, 'ACTIVE'),
('Printer', 'Electronics', 200, 0, 'INACTIVE'),
('USB Cable', 'Accessories', 10, 200, 'ACTIVE'),
('Webcam', 'Electronics', 80, 15, 'ACTIVE'),
('Headphone', 'Accessories', 120, 0, 'INACTIVE'),
('Tablet', 'Electronics', 600, 8, 'ACTIVE'),
('Speaker', 'Accessories', 150, 12, 'ACTIVE');
-- 1. phân loại sản phẩm theo giá tiền: 0-300(rẻ), 300-600 (bình thường), >600 ( đắt)
-- 2. phân loại tình trạng  theo số lượng tồn kho: 0- hết hàng, <=100( sắp hết hàng), >100 (hàng còn nhiều)

select * from products_session05 
where price between 300 and 600;

-- tìm kiếm tương đối theo chuỗi: tên sản phấm
select * where product_name like '%_a'; -- dấu_(1 kí tự), dấu % ( 1 xấu kí tự), '%P%'_ tìm kiếm theo tên p

-- Lọc ra các sản phẩm có giá tiền là 300 hoặc 600,1200 
select * from products_session05 
where price in (300,600,1200); -- so sánh với lần lượt các giá trị

-- AND, OR, NOT 
select * from products_session05
order by price; -- tự động sắp xếp bản ghi theo thứ tự tăng dần 

-- sắp xếp  theo thứ tự giảm dần , nếu số lượng bằng nhau thì sắp  xếp theo thứ tự tăng dần 
select * from products_session05 
order by stock desc, price;

-- Limit offset
select * from products_session05
limit 3 offset 6;

-- phân trang: Số trang (page_number), số phần tử  trên trang( size)
-- Mối liên hệ :
-- + limit =size
-- + offset= size * page_number
-- VD: mỗi trang có 3ptr, lấy trang số 3
select * from products_session05
limit 3 offset 6 ;
   
   -- Các toán tử trong WHERE
   -- Toán tử so sánh: =, >, <, ( 2 ngôi)
   -- từ khóa: between, like,in
   -- toán tử 1 ngôi: NOT
   
select * from products_session05
where price >5 or price <100 and stock = 10 or not id =1;
-- 1. lấy danh sách các sànr phẩm 
select * from products_session05 
where status in ('ACTIVE');
 -- 2. Lấy danh sách các sản phẩm được bán
select * from products_session05 

 -- 3. lấy tên và giá cae các sản phẩm có giá lớn hơn 100
 -- 4. lấy sản phẩm có gía khoảng 50-300 
 -- 5.  lấyc ác sản phảm thuộc nhóm Electronics
 -- 6. lấy các sản phẩm có tồn kho băng 0
 -- 7. lấy sp có tên chứa chữ "o"
-- 8. sắp xếp tăng dần theo giá
-- 9.  giảm dần theo giá
-- 10. 5 sp đầu tiên đang bán
 