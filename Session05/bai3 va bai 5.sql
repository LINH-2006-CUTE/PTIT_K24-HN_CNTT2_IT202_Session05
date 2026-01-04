
 create database order_ss05;
 use  order_ss05;
 
drop table if exists orders;
create table orders (
    order_id int primary key auto_increment,
    customer_id int,                      
    total decimal(10,2),             
    order_date date,                        
    status enum('pending', 'completed', 'cancel') 
);

insert into orders (customer_id, total, order_date, status) values
(1, 6000000, '2026-01-01', 'completed'),
(2, 4500000, '2026-01-02', 'completed'),
(3, 7000000, '2026-01-03', 'pending'),
(1, 1200000, '2026-01-04', 'cancel'),
(5, 5500000, '2026-01-05', 'completed'),
(2, 3000000, '2026-01-06', 'completed'),
(4, 8000000, '2026-01-07', 'completed');
select * from orders where status = 'completed';
select * from orders where total > 5000000;
select * from orders order by order_date desc limit 5;
select * from orders where status = 'completed' order by total desc;

select * from orders order by order_date desc limit 5;
select * from orders order by order_date desc limit 5 offset 5;
select * from orders order by order_date desc limit 5 offset 10;
select * from orders where status != 'cancel';