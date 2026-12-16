#-------------------FoodDelivery---------------------------------

create database food_delivery;

use food_delivery;


show databases;
select database();

create table customers(
customer_id int primary key,
customer_name varchar(100),
email varchar(100),
phone varchar(15),
address varchar(255),
created_at datetime
);

insert into customers
(customer_id, customer_name, email, phone, address, created_at)
values
(1, 'arun kumar', 'arun@example.com', '9876500001', 'chennai, tamil nadu', '2026-01-01 10:00:00'),
(2, 'priya sharma', 'priya@example.com', '9876500002', 'bangalore, karnataka', '2026-01-02 10:00:00'),
(3, 'rahul reddy', 'rahul@example.com', '9876500003', 'hyderabad, telangana', '2026-01-03 10:00:00'),
(4, 'divya rao', 'divya@example.com', '9876500004', 'vijayawada, andhra pradesh', '2026-01-04 10:00:00'),
(5, 'karthik menon', 'karthik@example.com', '9876500005', 'kochi, kerala', '2026-01-05 10:00:00'),
(6, 'sneha patel', 'sneha@example.com', '9876500006', 'mumbai, maharashtra', '2026-01-06 10:00:00'),
(7, 'vijay singh', 'vijay@example.com', '9876500007', 'delhi', '2026-01-07 10:00:00'),
(8, 'meena krishnan', 'meena@example.com', '9876500008', 'coimbatore, tamil nadu', '2026-01-08 10:00:00'),
(9, 'rohit verma', 'rohit@example.com', '9876500009', 'pune, maharashtra', '2026-01-09 10:00:00'),
(10, 'ananya das', 'ananya@example.com', '9876500010', 'kolkata, west bengal', '2026-01-10 10:00:00'),
(11, 'suresh babu', 'suresh@example.com', '9876500011', 'chittoor, andhra pradesh', '2026-01-11 10:00:00'),
(12, 'kavya nair', 'kavya@example.com', '9876500012', 'thiruvananthapuram, kerala', '2026-01-12 10:00:00'),
(13, 'manoj kumar', 'manoj@example.com', '9876500013', 'mysore, karnataka', '2026-01-13 10:00:00'),
(14, 'pavithra r', 'pavithra@example.com', '9876500014', 'madurai, tamil nadu', '2026-01-14 10:00:00'),
(15, 'akash gupta', 'akash@example.com', '9876500015', 'jaipur, rajasthan', '2026-01-15 10:00:00');

select * from customers;

create table restaurants(
restaurant_id int primary key,
restaurant_name varchar(150),
address varchar(255),
city varchar(100),
phone varchar(15),
created_at datetime
);

insert into restaurants
(restaurant_id, restaurant_name, address, city, phone, created_at)
values
(1, 'spice garden', 'anna nagar', 'chennai', '9000000001', '2026-01-01 09:00:00'),
(2, 'tandoori house', 'indiranagar', 'bangalore', '9000000002', '2026-01-02 09:00:00'),
(3, 'hyderabad biryani hub', 'ameerpet', 'hyderabad', '9000000003', '2026-01-03 09:00:00'),
(4, 'andhra spice kitchen', 'benz circle', 'vijayawada', '9000000004', '2026-01-04 09:00:00'),
(5, 'kerala taste', 'mg road', 'kochi', '9000000005', '2026-01-05 09:00:00'),
(6, 'mumbai food corner', 'andheri west', 'mumbai', '9000000006', '2026-01-06 09:00:00'),
(7, 'delhi dhaba', 'karol bagh', 'delhi', '9000000007', '2026-01-07 09:00:00'),
(8, 'coimbatore cafe', 'rs puram', 'coimbatore', '9000000008', '2026-01-08 09:00:00'),
(9, 'pune bites', 'koregaon park', 'pune', '9000000009', '2026-01-09 09:00:00'),
(10, 'bengal kitchen', 'salt lake', 'kolkata', '9000000010', '2026-01-10 09:00:00'),
(11, 'chittoor meals', 'greamspet', 'chittoor', '9000000011', '2026-01-11 09:00:00'),
(12, 'malabar kitchen', 'kazhakkoottam', 'thiruvananthapuram', '9000000012', '2026-01-12 09:00:00'),
(13, 'mysore masala', 'vijayanagar', 'mysore', '9000000013', '2026-01-13 09:00:00'),
(14, 'madurai mess', 'kk nagar', 'madurai', '9000000014', '2026-01-14 09:00:00'),
(15, 'rajasthani rasoi', 'vaishali nagar', 'jaipur', '9000000015', '2026-01-15 09:00:00');


create table menu(
menu_id int primary key,
restaurant_id int,
item_name varchar(150),
description varchar(255),
price decimal(10,2),
is_available boolean,
created_at datetime,
foreign key (restaurant_id) references restaurants(restaurant_id)
);

insert into menu
(menu_id, restaurant_id, item_name, description, price, is_available, created_at)
values
(1, 1, 'chicken biryani', 'spicy chicken biryani', 220.00, true, '2026-01-01 09:00:00'),
(2, 1, 'veg fried rice', 'fried rice with fresh vegetables', 140.00, true, '2026-01-02 09:00:00'),
(3, 2, 'paneer tikka', 'grilled paneer with spices', 180.00, true, '2026-01-03 09:00:00'),
(4, 2, 'butter naan', 'soft naan with butter', 50.00, true, '2026-01-04 09:00:00'),
(5, 3, 'hyderabadi biryani', 'traditional dum biryani', 250.00, true, '2026-01-05 09:00:00'),
(6, 3, 'chicken 65', 'crispy spicy chicken starter', 190.00, true, '2026-01-06 09:00:00'),
(7, 4, 'andhra chicken curry', 'spicy chicken curry', 230.00, true, '2026-01-07 09:00:00'),
(8, 4, 'ghee dosa', 'crispy dosa with ghee', 90.00, true, '2026-01-08 09:00:00'),
(9, 5, 'kerala parotta', 'layered flaky parotta', 40.00, true, '2026-01-09 09:00:00'),
(10, 5, 'fish curry', 'traditional kerala fish curry', 210.00, false, '2026-01-10 09:00:00'),
(11, 6, 'vada pav', 'mumbai style potato snack', 35.00, true, '2026-01-11 09:00:00'),
(12, 6, 'pav bhaji', 'spiced vegetables with bread', 120.00, true, '2026-01-12 09:00:00'),
(13, 7, 'butter chicken', 'creamy tomato chicken curry', 280.00, true, '2026-01-13 09:00:00'),
(14, 7, 'dal makhani', 'slow cooked black lentils', 170.00, true, '2026-01-14 09:00:00'),
(15, 8, 'masala dosa', 'dosa filled with potato masala', 100.00, true, '2026-01-15 09:00:00');


create table delivery_partners (
    delivery_partner_id int primary key,
    partner_name varchar(100),
    phone varchar(15),
    vehicle_number varchar(20),
    created_at datetime,
    is_available boolean
);

insert into delivery_partners
(delivery_partner_id, partner_name, phone, vehicle_number, created_at, is_available)
values
(1, 'arun kumar', '9100000001', 'ka01ab1001', '2026-01-01 08:00:00', true),
(2, 'ravi shankar', '9100000002', 'ka01ab1002', '2026-01-02 08:00:00', true),
(3, 'suresh reddy', '9100000003', 'ts09ab1003', '2026-01-03 08:00:00', false),
(4, 'manoj kumar', '9100000004', 'ap03ab1004', '2026-01-04 08:00:00', true),
(5, 'karthik raj', '9100000005', 'kl07ab1005', '2026-01-05 08:00:00', true),
(6, 'vijay singh', '9100000006', 'mh02ab1006', '2026-01-06 08:00:00', false),
(7, 'deepak yadav', '9100000007', 'dl01ab1007', '2026-01-07 08:00:00', true),
(8, 'naveen kumar', '9100000008', 'tn38ab1008', '2026-01-08 08:00:00', true),
(9, 'rahul verma', '9100000009', 'mh12ab1009', '2026-01-09 08:00:00', true),
(10, 'amit das', '9100000010', 'wb02ab1010', '2026-01-10 08:00:00', false),
(11, 'sai krishna', '9100000011', 'ap03ab1011', '2026-01-11 08:00:00', true),
(12, 'faizal p', '9100000012', 'kl01ab1012', '2026-01-12 08:00:00', true),
(13, 'pradeep shetty', '9100000013', 'ka09ab1013', '2026-01-13 08:00:00', false),
(14, 'senthil kumar', '9100000014', 'tn59ab1014', '2026-01-14 08:00:00', true),
(15, 'mohit sharma', '9100000015', 'rj14ab1015', '2026-01-15 08:00:00', true);


create table orders (
    order_id int primary key,
    customer_id int,
    restaurant_id int,
    delivery_partner_id int,
    order_date datetime,
    status varchar(20),
    total_amount decimal(10,2),

    foreign key (customer_id)
        references customers(customer_id),

    foreign key (restaurant_id)
        references restaurants(restaurant_id),

    foreign key (delivery_partner_id)
        references delivery_partners(delivery_partner_id)
);

insert into orders
(order_id, customer_id, restaurant_id, delivery_partner_id, order_date, status, total_amount)
values
(1, 1, 1, 1, '2026-10-10 10:00:00', 'delivered', 360.00),
(2, 2, 2, 2, '2026-10-10 10:15:00', 'delivered', 230.00),
(3, 3, 3, 3, '2026-10-10 10:30:00', 'preparing', 440.00),
(4, 4, 4, 4, '2026-10-10 11:00:00', 'confirmed', 320.00),
(5, 5, 5, 5, '2026-10-10 11:15:00', 'delivered', 290.00),
(6, 6, 6, 6, '2026-10-10 11:30:00', 'cancelled', 155.00),
(7, 7, 7, 7, '2026-10-10 12:00:00', 'delivered', 450.00),
(8, 8, 8, 8, '2026-10-10 12:15:00', 'preparing', 145.00),
(9, 9, 9, 9, '2026-10-10 12:30:00', 'delivered', 450.00),
(10, 10, 10, 10, '2026-10-10 13:00:00', 'confirmed', 210.00),
(11, 11, 11, 11, '2026-10-10 13:15:00', 'delivered', 300.00),
(12, 12, 12, 12, '2026-10-10 13:30:00', 'delivered', 275.00),
(13, 13, 13, 13, '2026-10-10 14:00:00', 'preparing', 340.00),
(14, 14, 14, 14, '2026-10-10 14:15:00', 'delivered', 220.00),
(15, 15, 15, 15, '2026-10-10 14:30:00', 'cancelled', 180.00);


create table order_items (
    order_item_id int primary key,
    order_id int,
    menu_id int,
    quantity int,
    price decimal(10,2),

    foreign key (order_id)
        references orders(order_id),

    foreign key (menu_id)
        references menu(menu_id)
);

use food_delivery;

use food_delivery;

insert into order_items
(order_item_id, order_id, menu_id, quantity, price)
values
(1, 1, 1, 1, 220.00),
(2, 2, 3, 1, 180.00),
(3, 3, 5, 1, 250.00),
(4, 4, 7, 1, 230.00),
(5, 5, 9, 2, 40.00),
(6, 6, 11, 1, 35.00),
(7, 7, 13, 1, 280.00),
(8, 8, 15, 1, 100.00),
(9, 9, 2, 1, 140.00),
(10, 10, 4, 1, 50.00),
(11, 11, 6, 1, 190.00),
(12, 12, 8, 1, 90.00),
(13, 13, 10, 1, 210.00),
(14, 14, 12, 1, 120.00),
(15, 15, 14, 1, 170.00);


use food_delivery;

create table payments (
    payment_id int primary key,
    order_id int,
    payment_method varchar(30),
    amount decimal(10,2),
    payment_status varchar(20),
    payment_date datetime,
    transaction_id varchar(100),

    foreign key (order_id)
        references orders(order_id)
);


insert into payments
(payment_id, order_id, payment_method, amount, payment_status, payment_date, transaction_id)
values
(1, 1, 'upi', 360.00, 'successful', '2026-10-10 10:05:00', 'txn10001'),
(2, 2, 'credit card', 230.00, 'successful', '2026-10-10 10:20:00', 'txn10002'),
(3, 3, 'debit card', 440.00, 'pending', '2026-10-10 10:35:00', 'txn10003'),
(4, 4, 'cash', 320.00, 'pending', '2026-10-10 11:05:00', 'txn10004'),
(5, 5, 'upi', 290.00, 'successful', '2026-10-10 11:20:00', 'txn10005'),
(6, 6, 'credit card', 155.00, 'failed', '2026-10-10 11:35:00', 'txn10006'),
(7, 7, 'debit card', 450.00, 'successful', '2026-10-10 12:05:00', 'txn10007'),
(8, 8, 'upi', 145.00, 'pending', '2026-10-10 12:20:00', 'txn10008'),
(9, 9, 'credit card', 450.00, 'successful', '2026-10-10 12:35:00', 'txn10009'),
(10, 10, 'cash', 210.00, 'pending', '2026-10-10 13:05:00', 'txn10010'),
(11, 11, 'upi', 300.00, 'successful', '2026-10-10 13:20:00', 'txn10011'),
(12, 12, 'debit card', 275.00, 'successful', '2026-10-10 13:35:00', 'txn10012'),
(13, 13, 'credit card', 340.00, 'pending', '2026-10-10 14:05:00', 'txn10013'),
(14, 14, 'upi', 220.00, 'successful', '2026-10-10 14:20:00', 'txn10014'),
(15, 15, 'cash', 180.00, 'failed', '2026-10-10 14:35:00', 'txn10015');




create table reviews (
    review_id int primary key,
    customer_id int,
    restaurant_id int,
    rating int,
    review_text varchar(500),
    created_at datetime,

    foreign key (customer_id)
        references customers(customer_id),

    foreign key (restaurant_id)
        references restaurants(restaurant_id)
);

insert into reviews
(review_id, customer_id, restaurant_id, rating, review_text, created_at)
values
(1, 1, 1, 5, 'excellent food and great taste', '2026-10-10 10:00:00'),
(2, 2, 2, 4, 'good food and quick service', '2026-10-10 10:15:00'),
(3, 3, 3, 5, 'best biryani in the city', '2026-10-10 10:30:00'),
(4, 4, 4, 4, 'spicy food with good quality', '2026-10-10 11:00:00'),
(5, 5, 5, 3, 'food was good but delivery was slow', '2026-10-10 11:15:00'),
(6, 6, 6, 4, 'tasty food and reasonable prices', '2026-10-10 11:30:00'),
(7, 7, 7, 5, 'excellent service and delicious food', '2026-10-10 12:00:00'),
(8, 8, 8, 4, 'fresh food and nice flavour', '2026-10-10 12:15:00'),
(9, 9, 9, 3, 'average taste but good packaging', '2026-10-10 12:30:00'),
(10, 10, 10, 5, 'amazing food and fast service', '2026-10-10 13:00:00'),
(11, 11, 11, 4, 'homestyle food with good taste', '2026-10-10 13:15:00'),
(12, 12, 12, 5, 'delicious meals and fresh ingredients', '2026-10-10 13:30:00'),
(13, 13, 13, 3, 'good food but slightly expensive', '2026-10-10 14:00:00'),
(14, 14, 14, 4, 'nice food and friendly service', '2026-10-10 14:15:00'),
(15, 15, 15, 5, 'excellent quality and taste', '2026-10-10 14:30:00');
