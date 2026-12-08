
-- ==========================================
-- ecommerce database practical assignment
-- date and time functions
-- ==========================================

-- create database

create database ecommerce_db_friend;
use ecommerce_db_friend;


-- ==========================================
-- 1. create tables
-- ==========================================

create table customers (
    customer_id int primary key,
    customer_name varchar(50),
    city varchar(50),
    email varchar(100),
    registration_date date
);


create table products (
    product_id int primary key,
    product_name varchar(100),
    category varchar(50),
    price decimal(10,2),
    stock int
);


create table orders (
    order_id int primary key,
    customer_id int,
    order_date date,
    delivery_date date,
    order_amount decimal(10,2) default 0,
    order_status varchar(30),
    foreign key(customer_id) references customers(customer_id)
);


create table order_items (
    item_id int primary key,
    order_id int,
    product_id int,
    quantity int,
    unit_price decimal(10,2),
    foreign key(order_id) references orders(order_id),
    foreign key(product_id) references products(product_id)
);


-- ==========================================
-- 2. insert customer records
-- ==========================================

insert into customers values
(1,'Omkar Bhosale','Pune','omkar@gmail.com','2023-10-12'),
(2,'Tanvi Mishra','Mumbai','tanvi@gmail.com','2023-11-18'),
(3,'Harsh Vardhan','Delhi','harsh@gmail.com','2024-01-05'),
(4,'Sakshi Pawar','Kolhapur','sakshi@gmail.com','2024-02-14'),
(5,'Ishaan Gupta','Nagpur','ishaan@gmail.com','2024-03-09'),
(6,'Aditi Chavan','Pune','aditi@gmail.com','2024-04-16'),
(7,'Pranav Kulkarni','Nashik','pranav@gmail.com','2024-05-21'),
(8,'Ritika Sharma','Bangalore','ritika@gmail.com','2024-06-13'),
(9,'Kunal Desai','Surat','kunal@gmail.com','2024-07-08'),
(10,'Nisha Rane','Mumbai','nisha@gmail.com','2024-08-19'),
(11,'Abhishek Soni','Jaipur','abhishek@gmail.com','2024-09-24'),
(12,'Palak Arora','Chandigarh','palak@gmail.com','2024-10-17'),
(13,'Vedant Joshi','Pune','vedant@gmail.com','2025-01-11'),
(14,'Shreya Nair','Kochi','shreya@gmail.com','2025-02-23'),
(15,'Rudra Singh','Lucknow','rudra@gmail.com','2025-03-14'),
(16,'Anushree Roy','Kolkata','anushree@gmail.com','2025-04-28'),
(17,'Parth Mehra','Delhi','parth@gmail.com','2025-06-15'),
(18,'Zoya Khan','Hyderabad','zoya@gmail.com','2025-08-20'),
(19,'Ayaan Kapoor','Indore','ayaan@gmail.com','2026-01-13'),
(20,'Kiara Shetty','Mysore','kiara@gmail.com','2026-03-18');


-- ==========================================
-- 3. insert product records
-- ==========================================

insert into products values
(301,'Asus Vivobook','Electronics',58000,20),
(302,'Realme Smartphone','Electronics',22000,35),
(303,'Mechanical Keyboard','Accessories',2800,40),
(304,'USB Mouse','Accessories',650,70),
(305,'Acer Monitor','Electronics',13500,25),
(306,'Boat Headphones','Accessories',1800,50),
(307,'Lenovo Tablet','Electronics',29000,18),
(308,'Wireless Webcam','Accessories',3200,25),
(309,'Digital Watch','Electronics',6500,30),
(310,'Mini Projector','Electronics',12500,15),
(311,'Wooden Chair','Furniture',5500,20),
(312,'Office Desk','Furniture',10500,14),
(313,'Sports Shoes','Fashion',2800,45),
(314,'Laptop Bag','Fashion',1600,60),
(315,'Home Theatre','Electronics',18000,10);


-- ==========================================
-- 4. insert order records
-- ==========================================

insert into orders values
(3001,1,'2024-01-08','2024-01-11',60800,'Delivered'),
(3002,2,'2024-02-19','2024-02-23',23800,'Delivered'),
(3003,3,'2024-03-14','2024-03-17',4100,'Delivered'),
(3004,4,'2024-04-11','2024-04-16',13500,'Delivered'),
(3005,5,'2024-05-21','2024-05-24',6500,'Delivered'),
(3006,6,'2024-06-09','2024-06-13',29000,'Delivered'),
(3007,7,'2024-07-16','2024-07-20',5600,'Delivered'),
(3008,8,'2024-08-22','2024-08-25',2800,'Delivered'),
(3009,9,'2024-10-18','2024-10-23',7300,'Delivered'),
(3010,10,'2024-12-14','2024-12-18',18000,'Delivered'),
(3011,11,'2025-01-17','2025-01-20',22000,'Delivered'),
(3012,12,'2025-02-09','2025-02-15',5000,'Delivered'),
(3013,13,'2025-03-18','2025-03-21',58000,'Delivered'),
(3014,14,'2025-04-24','2025-04-28',13700,'Delivered'),
(3015,15,'2025-05-16','2025-05-21',27000,'Delivered'),
(3016,16,'2025-06-20','2025-06-24',8300,'Delivered'),
(3017,17,'2025-07-12','2025-07-17',5600,'Delivered'),
(3018,18,'2025-09-07','2025-09-10',29000,'Delivered'),
(3019,19,'2025-10-16',NULL,1800,'Shipped'),
(3020,20,'2025-12-19',NULL,2800,'Cancelled'),
(3021,1,'2026-01-21','2026-01-25',58000,'Delivered'),
(3022,2,'2026-02-13','2026-02-19',18000,'Delivered'),
(3023,3,'2026-03-16','2026-03-19',4100,'Delivered'),
(3024,4,'2026-04-19','2026-04-23',13500,'Delivered'),
(3025,5,'2026-06-15','2026-06-20',29000,'Delivered'),
(3026,6,'2026-07-11','2026-07-14',5500,'Delivered'),
(3027,7,'2026-08-17',NULL,10500,'Pending'),
(3028,8,'2026-09-20','2026-09-24',22000,'Delivered'),
(3029,9,'2026-10-12',NULL,1600,'Shipped'),
(3030,10,'2026-11-18','2026-11-22',6500,'Delivered');


-- ==========================================
-- 5. insert order item records
-- ==========================================

insert into order_items values
(1,3001,301,1,58000),
(2,3001,303,1,2800),
(3,3002,302,1,22000),
(4,3002,306,1,1800),
(5,3003,304,2,650),
(6,3003,308,1,2800),
(7,3004,305,1,13500),
(8,3005,309,1,6500),
(9,3006,307,1,29000),
(10,3007,313,2,2800),
(11,3008,314,1,2800),
(12,3009,311,1,5500),
(13,3009,304,2,900),
(14,3010,315,1,18000),
(15,3011,302,1,22000),
(16,3012,306,1,1800),
(17,3012,308,1,3200),
(18,3013,301,1,58000),
(19,3014,312,1,10500),
(20,3014,314,2,1600),
(21,3015,307,1,29000),
(22,3016,309,1,6500),
(23,3016,306,1,1800),
(24,3017,313,2,2800),
(25,3018,307,1,29000),
(26,3019,306,1,1800),
(27,3020,303,1,2800),
(28,3021,301,1,58000),
(29,3022,315,1,18000),
(30,3023,304,2,650),
(31,3023,308,1,2800),
(32,3024,305,1,13500),
(33,3025,307,1,29000),
(34,3026,311,1,5500),
(35,3027,312,1,10500),
(36,3028,302,1,22000),
(37,3029,314,1,1600),
(38,3030,309,1,6500);


-- ==========================================
-- 6. display all table records
-- ==========================================

select * from customers;

select * from products;

select * from orders;

select * from order_items;


-- ==========================================
-- assignment: date and time functions
-- ==========================================


-- 1. display today's date

select current_date();


-- 2. display current date and time

select current_timestamp();


-- 3. display order id and order year

select order_id,
       extract(year from order_date) as order_year
from orders;


-- 4. display order id and order month

select order_id,
       extract(month from order_date) as order_month
from orders;


-- 5. display order id and order day

select order_id,
       extract(day from order_date) as order_day
from orders;


-- 6. display all orders placed in 2025

select *
from orders
where order_date >= '2025-01-01'
and order_date < '2026-01-01';


-- 7. display all orders placed in june

select *
from orders
where month(order_date) = 6;


-- 8. display orders placed between january and june 2024

select *
from orders
where year(order_date) = 2024
and month(order_date) between 1 and 6;


-- 9. calculate delivery days for every order

select order_id,
       timestampdiff(day, order_date, delivery_date) as delivery_days
from orders;


-- 10. find orders delivered within 5 days

select *
from orders
where delivery_date is not null
and order_status = 'Delivered'
and datediff(delivery_date, order_date) between 0 and 5;


-- 11. add 15 days to every order date

select order_id,
       order_date,
       date_add(order_date, interval 15 day) as future_date
from orders;


-- 12. subtract 10 days from every delivery date

select order_id,
       delivery_date,
       date_sub(delivery_date, interval 10 day) as previous_date
from orders;


-- 13. calculate difference between order date and delivery date

select order_id,
       datediff(delivery_date, order_date) as total_days
from orders;


-- 14. display order dates in dd-mm-yyyy format

select order_id,
       date_format(order_date, '%d-%m-%Y') as formatted_date
from orders;


-- 15. display order dates in month-year format

select order_id,
       date_format(order_date, '%b-%Y') as month_year
from orders;


-- 16. find total number of orders placed in each month

select date_format(order_date, '%Y-%m') as order_month,
       count(order_id) as total_orders
from orders
group by year(order_date), month(order_date)
order by year(order_date), month(order_date);


-- 17. calculate total sales for every year

select extract(year from order_date) as order_year,
       sum(order_amount) as total_sales
from orders
group by extract(year from order_date)
order by order_year;


-- 18. find the month with the highest sales

select date_format(order_date, '%M-%Y') as highest_sales_month,
       sum(order_amount) as total_sales
from orders
group by year(order_date), month(order_date)
order by total_sales desc
limit 1;


-- 19. find average delivery time for every year

select year(order_date) as order_year,
       round(avg(timestampdiff(day, order_date, delivery_date)), 2) as average_days
from orders
where delivery_date is not null
group by year(order_date)
order by order_year;


-- 20. display customer names and order dates using join
-- calculate how many days they took to receive their orders

select cu.customer_name,
       ord.order_date,
       ord.delivery_date,
       datediff(ord.delivery_date, ord.order_date) as delivery_days
from customers cu
inner join orders ord
on cu.customer_id = ord.customer_id;
