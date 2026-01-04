create database session05;
use session05;

-- bai1
create table products(
	product_id int primary key,
    product_name varchar(255),
    price decimal(10,2),
    stock int,
    status enum('active', 'inactive')
);

insert into products
values(1, "A", 100000, 25, 'active'),
(2, "B", 10000, 25, 'inactive'),
(3, "C", 1500000, 25, 'active'),
(4, "D", 200000, 25, 'inactive'),
(5, "E", 2300000, 25, 'active');

select * from products;
select * from products where status = 'active';
select * from products where price > 1000000;
select * from products where status = 'active'order by price asc;

-- bai2
create table customers(
	customer_id int primary key,
    full_name varchar(255),
    email varchar(255),
    city varchar(255),
    status enum('active','inactive')
);

insert into customers
values(1, "b", 'A@gmail.com',"TP.HCM", "inactive"),
(2, "a", 'B@gmail.com',"Hà Nội", "active");

select * from customers;
select * from customers where city = "TP.HCM";
select * from customers where city = "Hà Nội" and status = 'active';
select * from customers order by full_name asc;

-- bai3
create table orders(
	order_id int,
    customer_id int,
    total_amount decimal(10,2),
    order_date date,
	status ENUM('pending', 'completed', 'cancelled')
);

insert into orders
values(1,1, 100000, '2006-12-12',  'pending'),
(2,1, 10000000, '2006-12-12', 'completed'),
(3,1, 5100000, '2006-12-12', 'completed'),
(4,1, 6100000, '2006-12-12', 'completed'),
(5,1, 7100000, '2006-12-12', 'completed');

select * from orders where status = 'completed';
select * from orders where total_amount > 5000000;
select * from orders limit 5;
select * from orders where status = 'completed' order by total_amount desc;

-- bai4
create table products(
	product_id int primary key,
    product_name varchar(255),
    price decimal(10,2),
    stock int,
    sold_quantity int,
    status enum('active', 'inactive')
);

INSERT INTO products  
VALUES
(1, 'iPhone 15 Pro', 28000000, 50, 120, 'active'),
(2, 'Samsung Galaxy S23', 19000000, 30, 85, 'active'),
(3, 'MacBook Air M2', 24500000, 20, 45, 'active'),
(4, 'Chuột Logitech G502', 1200000, 150, 300, 'active'),
(5, 'Bàn phím cơ AKKO', 1500000, 80, 150, 'active'),
(6, 'Tai nghe Sony XM5', 6500000, 15, 60, 'active'),
(7, 'Màn hình Dell UltraSharp', 8200000, 10, 25, 'active'),
(8, 'Loa Bluetooth Marshall', 4500000, 0, 90, 'inactive'),
(9, 'Ổ cứng SSD 1TB', 1800000, 200, 400, 'active'),
(10, 'Webcam Logitech C922', 2100000, 40, 75, 'active'),
(11, 'iPad Pro M2', 22000000, 12, 35, 'active'),
(12, 'Sạc dự phòng Anker', 800000, 300, 550, 'active'),
(13, 'Bút vẽ cảm ứng Wacom', 3500000, 5, 10, 'active'),
(14, 'Máy in HP LaserJet', 4200000, 0, 15, 'inactive'),
(15, 'Túi chống sốc Laptop', 350000, 500, 1000, 'active');

select * from products order by sold_quantity desc limit 10;
select * from products order by sold_quantity desc limit 5 offset 10;
select * from products where price < 2000000 order by sold_quantity desc;

-- bai5
create table orders(
	order_id int,
    customer_id int,
    total_amount decimal(10,2),
    order_date date,
	status ENUM('pending', 'completed', 'cancelled')
);

INSERT INTO orders
VALUES
(1, 101, 1500000, '2025-12-01', 'completed'),
(2, 102, 200000, '2025-12-02', 'pending'),
(3, 103, 500000, '2025-12-03', 'completed'),
(4, 104, 1200000, '2025-12-04', 'cancelled'),
(5, 105, 800000, '2025-12-05', 'pending'),
(6, 106, 2500000, '2025-12-06', 'completed'),
(7, 107, 300000, '2025-12-07', 'pending'),
(8, 108, 450000, '2025-12-08', 'cancelled'), 
(9, 109, 900000, '2025-12-09', 'completed'),
(10, 110, 150000, '2025-12-10', 'pending'),
(11, 111, 3500000, '2025-12-11', 'completed'),
(12, 112, 700000, '2025-12-12', 'pending'),
(13, 113, 1100000, '2025-12-13', 'completed'),
(14, 114, 600000, '2025-12-14', 'pending'),
(15, 115, 2200000, '2025-12-15', 'completed'),
(16, 116, 100000, '2025-12-16', 'pending'),
(17, 117, 550000, '2025-12-17', 'completed');

select * from orders where status != 'cancelled' order by order_date desc limit 5;
select * from orders where status != 'cancelled' order by order_date desc limit 5 offset 5;
select * from orders where status != 'cancelled' order by order_date desc limit 5 offset 10;


-- bai6
create table products(
	product_id int primary key,
    product_name varchar(255),
    price decimal(10,2),
    stock int,
    status enum('active', 'inactive')
);

INSERT INTO products (product_id, product_name, price, stock, status) VALUES
(1, 'iPhone 13', 22000000, 50, 'active'),
(2, 'Ốp lưng Silicon', 150000, 200, 'active'),
(3, 'Sạc dự phòng 20000mAh', 850000, 100, 'active'),
(4, 'Tai nghe Bluetooth A1', 1200000, 45, 'active'),
(5, 'Chuột không dây M1', 450000, 0, 'inactive'),
(6, 'Bàn phím cơ K2', 1800000, 30, 'active'),
(7, 'Lót chuột cỡ lớn', 250000, 150, 'active'),
(8, 'Loa Mini Speaker', 950000, 20, 'active'),
(9, 'Cáp sạc Type-C', 120000, 500, 'active'),
(10, 'Giá đỡ điện thoại', 180000, 60, 'active'),
(11, 'Tai nghe Gaming GPRO', 2500000, 15, 'active'),
(12, 'USB 64GB', 350000, 80, 'active'),
(13, 'Webcam HD 1080p', 1450000, 12, 'active'),
(14, 'Mic thu âm chuyên dụng', 2800000, 8, 'active'),
(15, 'Đèn LED livestream', 550000, 25, 'inactive'),
(16, 'Pin dự phòng Mini', 400000, 90, 'active'),
(17, 'Túi chống sốc Laptop', 350000, 110, 'active'),
(18, 'Quạt tản nhiệt Laptop', 650000, 40, 'active'),
(19, 'Bút cảm ứng Stylus', 1100000, 18, 'active'),
(20, 'Tay cầm chơi game', 1350000, 22, 'active');

select * from products where status = 'active' and price between 1000000 and 3000000 order by price asc limit 10;
select * from products where status = 'active' and price between 1000000 and 3000000 order by price asc limit 10 offset 10;