create database session04_hw;
use session04_hw;
drop table if exists products_session04_hw;
create table products_session04_hw (
    products_id int primary key auto_increment,
    products_name varchar(255),
    price decimal(10,2),
    stock int,
    status enum('active', 'inactive'),
    sold_quantity int default 0
);

insert into products_session04_hw (products_name, price, stock, status) values
('laptop', 15000000, 10, 'active'),
('đèn học', 500000, 50, 'active'),
('bàn phím', 1200000, 20, 'active'),
('tivi', 4000000, 5, 'active'),
('giá sách', 200000, 0, 'inactive');

select * from products_session04_hw;
select * from products_session04_hw where status = 'active';
select * from products_session04_hw where price > 1000000;
select * from products_session04_hw where status = 'active' order by price asc;
-- Bai4 
select * from products_session04_hw 
order by sold_quantity desc 
limit 10;

select * from products_session04_hw 
order by sold_quantity desc 
limit 5 offset 10;


select * from products_session04_hw 
where price < 2000000 
order by sold_quantity desc;
 