create database  customer_ss05;
use customer_ss05;
drop table if exists customers;
create table customers (
    customer_id int primary key auto_increment, 
    full_name varchar(255) not null,         
    email varchar(255) not null,               
    city varchar(255),                         
    status enum('active', 'inactive')           
);
insert into customers (full_name, email, city, status) values
('nguyễn văn a', 'a@gmail.com', 'hà nội', 'active'),
('trần thị b', 'b@gmail.com', 'tp.hcm', 'active'),
('lê văn c', 'c@gmail.com', 'hà nội', 'inactive'),
('phạm thị d', 'd@gmail.com', 'tp.hcm', 'inactive'),
('hoàng văn e', 'e@gmail.com', 'đà nẵng', 'active'),
('ngô thị f', 'f@gmail.com', 'hà nội', 'active');

select * from customers;
select * from customers where city = 'tp.hcm';
select * from customers where status = 'active' and city = 'hà nội';
select * from customers order by full_name asc;
