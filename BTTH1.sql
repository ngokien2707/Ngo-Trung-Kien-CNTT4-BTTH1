create database order_manage;
use order_manage;
create table customers(
	id int primary key auto_increment,
    full_name varchar(50) not null,
    phone varchar(50) not null,
    address varchar(50) not null,
    customer_type varchar(50) check( customer_type in('Normal','Vip')) default 'Normal'
);
create table products (
	id int primary key auto_increment,
    product_name varchar(50) not null,
    category varchar(50) not null,
    price int not null,
    stock int not null check(stock>=0)
);
create table orders(
	id int auto_increment primary key,
    customer_id int,
    order_date date,
    status varchar(50) check(status in ('Completed','Cancelled')) default 'Completed',
    foreign key(customer_id) references customers (id)
);
create table order_details(
	id int primary key,
    order_id int,
    product_id int,
    quantity int not null check(quantity>0),
    total_price decimal(10,2) not null check(total_price >0),
    foreign key (order_id) references orders(id),
    foreign key (product_id) references products(id)
);
insert into customers (full_name, phone, address, customer_type) 
values
('Nguyen Van A', '090000001', 'HN', 'VIP'),
('Tran Thi B', '090000002', 'HN', 'Normal'),
('Le Van C', '090000003', 'HCM', 'VIP'),
('Pham Thi D', '090000004', 'DN', 'Normal'),
('Hoang Van E', '090000005', 'HN', 'Normal'),
('Do Thi F', '090000006', 'HCM', 'Normal'),
('Bui Van G', '090000007', 'DN', 'Normal');
insert into products (product_name, category, price, stock)
 values
('Laptop Dell', 'Electronics', 1500, 10),
('iPhone 14', 'Electronics', 1200, 5),
('Samsung TV', 'Electronics', 800, 0),
('Nike Shoes', 'Fashion', 100, 20),
('Adidas Shirt', 'Fashion', 50, 15),
('Jeans', 'Fashion', 60, 12),
('Milk', 'Food', 2, 100),
('Bread', 'Food', 1, 200),
('Eggs', 'Food', 3, 150),
('Coffee', 'Food', 5, 80);
insert into orders (customer_id, order_date, status)
values
(1, '2026-04-01', 'completed'),
(2, '2026-04-02', 'completed'),
(3, '2026-04-03', 'cancelled'),
(4, '2026-04-04', 'completed'),
(5, '2026-04-05', 'completed');

insert into order_details (order_id, product_id, quantity, total_price)
 values
(1, 1, 1, 1500),
(1, 4, 2, 200),

(2, 2, 1, 1200),
(2, 5, 2, 100),

(3, 3, 1, 800),
(3, 6, 1, 60),

(4, 7, 5, 10),
(4, 8, 10, 10),
(4, 9, 5, 15),

(5, 1, 1, 1500),
(5, 10, 2, 10),
(5, 4, 1, 100);
update products
set stock = stock - 5
where id = 1;
