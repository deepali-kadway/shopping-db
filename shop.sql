-- Create Database named Shopping
create database shopping;

-- Use DB:
use shopping;

-- create tables in the shopping db
create table product_categories(
id int,
title varchar(45)
);

alter table product_categories
change column id id int primary key;

create table products(
id int,
title varchar(45),
description mediumtext,
product_category_id int,
foreign key (product_category_id) references product_categories(id),
price double,
quantity int
);

create table orders(
id int,
product_id int,
foreign key (product_id) references products(product_category_id),
name varchar(45),
email varchar(45),
order_date datetime
);

-- Insert data into database
insert into product_categories(id, title)
values (0001, "Books"), (0002, "Clothing"), (0003, "Electronics");
select * from product_categories;

insert into products(id, title, description, product_category_id, price, quantity)
values (1, "Atomic Habbits", "best selling book", 0001, 50, 10),
(2, "The Psychology of Money", "best selling book", 0001, 60, 10),
(1, "Linen Polka Dress", "summer outfits", 0002, 150, 100),
(2, "Oversized Sweatshirt", "fall outfits", 0002, 200, 90),
(1, "Earpods", "iPhone 16 earpods", 0003, 250, 50),
(2, "Charging Cable", "recharge your iPhone 16", 0003, 40, 40),
(3, "Adapter", "recharge your iPhone 16", 0003, 70, 40);
select * from products;

insert into orders(id, product_id, name, email, order_date)
values (101, 0001, "John", "john@gmail.com", '2025-08-05 14:30:00'),
(102, 0002, "Jade", "john@gmail.com", '2025-08-06 14:30:00'),
(103, 0003, "Jolly", "john@gmail.com", '2025-08-06 20:30:00'),
(104, 0003, "Mila", "mila@gmail.com", '2025-08-06 21:00:00');

insert into orders(id, product_id, name, email, order_date)
values (105, 0001, "Roma", "roma@gmail.com", '2025-08-05 12:30:00'),
(106, 0001, "Ben", "Ben@gmail.com", '2025-08-05 11:00:00');

select * from orders;

-- Get all orders from the most recent to the oldest.
select * from orders order by order_date desc;

-- Get all products belonging to a particular category.
select * from products where product_category_id=0002;

-- Get the top three most expensive products in the products table.
select id, title, description, price from products order by price desc limit 3;

-- Get the total number of products under each product category.
select count(id), group_concat(title), product_category_id from products group by product_category_id;

-- Get the top three selling products based on the number of orders.
select product_id, count(*) as total_orders
from orders
group by product_id
order by total_orders desc;