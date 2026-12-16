show databases;

#-----------BookMyShow-------------------
create database bookmyshow;
use bookmyshow;

create table users(
user_id int primary key,
user_name varchar(100),
email varchar(100) unique,
phone varchar(15),
created_at datetime
);

insert into users
(user_id, user_name, email, phone, created_at)
values
(1, 'kamalesh', 'kamalesh@example.com', '9000000001', '2026-01-01 10:00:00'),
(2, 'rahul', 'rahul@example.com', '9000000002', '2026-01-02 11:00:00'),
(3, 'priya', 'priya@example.com', '9000000003', '2026-01-03 12:00:00'),
(4, 'arun', 'arun@example.com', '9000000004', '2026-01-04 13:00:00'),
(5, 'sneha', 'sneha@example.com', '9000000005', '2026-01-05 14:00:00'),
(6, 'vijay', 'vijay@example.com', '9000000006', '2026-01-06 10:00:00'),
(7, 'ananya', 'ananya@example.com', '9000000007', '2026-01-07 11:00:00'),
(8, 'karthik', 'karthik@example.com', '9000000008', '2026-01-08 12:00:00'),
(9, 'divya', 'divya@example.com', '9000000009', '2026-01-09 13:00:00'),
(10, 'sanjay', 'sanjay@example.com', '9000000010', '2026-01-10 14:00:00'),
(11, 'meena', 'meena@example.com', '9000000011', '2026-01-11 10:00:00'),
(12, 'ajay', 'ajay@example.com', '9000000012', '2026-01-12 11:00:00'),
(13, 'keerthi', 'keerthi@example.com', '9000000013', '2026-01-13 12:00:00'),
(14, 'rohan', 'rohan@example.com', '9000000014', '2026-01-14 13:00:00'),
(15, 'neha', 'neha@example.com', '9000000015', '2026-01-15 14:00:00');

select * from users;

create table movies(
movie_id int primary key,
movie_name  varchar(150),
language varchar(30),
genre varchar(30),
duration int,
release_date date,
rating decimal(2,1)
);

insert into movies
(movie_id, movie_name, language, genre, duration, release_date, rating)
values
(1, 'leo', 'tamil', 'action', 164, '2023-10-19', 8.0),
(2, 'jailer', 'tamil', 'action', 168, '2023-08-10', 7.8),
(3, 'vikram', 'tamil', 'thriller', 175, '2022-06-03', 8.3),
(4, 'master', 'tamil', 'action', 179, '2021-01-13', 7.3),
(5, 'rrr', 'telugu', 'action', 182, '2022-03-25', 8.0),
(6, 'bahubali', 'telugu', 'fantasy', 159, '2015-07-10', 8.0),
(7, 'kalki 2898 ad', 'telugu', 'sci-fi', 180, '2024-06-27', 7.5),
(8, 'pushpa 2', 'telugu', 'action', 200, '2024-12-05', 7.6),
(9, 'jawan', 'hindi', 'action', 169, '2023-09-07', 7.5),
(10, 'pathaan', 'hindi', 'action', 146, '2023-01-25', 5.9),
(11, 'dangal', 'hindi', 'drama', 161, '2016-12-23', 8.3),
(12, '3 idiots', 'hindi', 'comedy', 170, '2009-12-25', 8.4),
(13, 'kgf chapter 1', 'kannada', 'action', 156, '2018-12-21', 8.2),
(14, 'kantara', 'kannada', 'thriller', 148, '2022-09-30', 8.2),
(15, '777 charlie', 'kannada', 'drama', 164, '2022-06-10', 8.0),
(16, 'premalu', 'malayalam', 'romance', 156, '2024-02-09', 7.8);

select * from movies;

create table theatres(
theatre_id int primary key,
theatre_name varchar(150),
city varchar(50),
address varchar(200)
);

insert into theatres
(theatre_id, theatre_name, city, address)
values
(1, 'pvr nexus', 'bangalore', 'koramangala'),
(2, 'inox garuda mall', 'bangalore', 'mg road'),
(3, 'cinepolis royal meenakshi', 'bangalore', 'bannerghatta road'),
(4, 'pvr orion mall', 'bangalore', 'rajajinagar'),
(5, 'inox forum mall', 'hyderabad', 'kukatpally'),
(6, 'pvr central mall', 'hyderabad', 'punjagutta'),
(7, 'asian cinemas', 'hyderabad', 'ameerpet'),
(8, 'amb cinemas', 'hyderabad', 'gachibowli'),
(9, 'pvr phoenix', 'chennai', 'velachery'),
(10, 'inox chennai city centre', 'chennai', 'mylapore'),
(11, 'ags cinemas', 'chennai', 'navalur'),
(12, 'rohini cinemas', 'chennai', 'koyambedu'),
(13, 'pvr vr mall', 'mumbai', 'andheri'),
(14, 'inox r city', 'mumbai', 'ghatkopar'),
(15, 'cinepolis seawoods', 'mumbai', 'navi mumbai');


create table shows(
show_id int primary key,
movie_id int,
theatre_id int,
show_date date,
show_time time,
ticket_price decimal(8,2),
foreign key (movie_id) references movies(movie_id),
foreign key (theatre_id) references theatres(theatre_id)
);

use bookmyshow;

insert into shows
(show_id, movie_id, theatre_id, show_date, show_time, ticket_price)
values
(1, 1, 1, '2026-10-12', '10:00:00', 250.00),
(2, 2, 2, '2026-10-12', '13:00:00', 280.00),
(3, 3, 3, '2026-10-12', '16:00:00', 300.00),
(4, 4, 4, '2026-10-12', '19:00:00', 250.00),
(5, 5, 5, '2026-10-13', '10:30:00', 320.00),
(6, 6, 6, '2026-10-13', '13:30:00', 270.00),
(7, 7, 7, '2026-10-13', '16:30:00', 350.00),
(8, 8, 8, '2026-10-13', '20:00:00', 300.00),
(9, 9, 9, '2026-10-14', '10:00:00', 240.00),
(10, 10, 10, '2026-10-14', '13:00:00', 260.00),
(11, 11, 11, '2026-10-14', '16:00:00', 280.00),
(12, 12, 12, '2026-10-14', '19:00:00', 220.00),
(13, 13, 13, '2026-10-15', '10:30:00', 300.00),
(14, 14, 14, '2026-10-15', '13:30:00', 280.00),
(15, 15, 15, '2026-10-15', '16:30:00', 250.00);


show tables;

create table booking(
booking_id int primary key,
user_id int,
show_id int,
booking_date datetime,
total_amount decimal(10,2),
booking_status varchar(20),
foreign key (user_id) references users(user_id),
foreign key (show_id) references shows(show_id)
);


use bookmyshow;

insert into booking
(booking_id, user_id, show_id, booking_date, total_amount, booking_status)
values
(1, 1, 1, '2026-10-11 10:00:00', 250.00, 'confirmed'),
(2, 2, 2, '2026-10-11 10:15:00', 280.00, 'confirmed'),
(3, 3, 3, '2026-10-11 10:30:00', 600.00, 'confirmed'),
(4, 4, 4, '2026-10-11 11:00:00', 250.00, 'pending'),
(5, 5, 5, '2026-10-11 11:15:00', 640.00, 'confirmed'),
(6, 6, 6, '2026-10-11 11:30:00', 270.00, 'cancelled'),
(7, 7, 7, '2026-10-11 12:00:00', 700.00, 'confirmed'),
(8, 8, 8, '2026-10-11 12:15:00', 600.00, 'confirmed'),
(9, 9, 9, '2026-10-11 12:30:00', 480.00, 'confirmed'),
(10, 10, 10, '2026-10-11 13:00:00', 260.00, 'pending'),
(11, 11, 11, '2026-10-11 13:15:00', 560.00, 'confirmed'),
(12, 12, 12, '2026-10-11 13:30:00', 440.00, 'confirmed'),
(13, 13, 13, '2026-10-11 14:00:00', 600.00, 'confirmed'),
(14, 14, 14, '2026-10-11 14:15:00', 560.00, 'cancelled'),
(15, 15, 15, '2026-10-11 14:30:00', 500.00, 'confirmed');


show tables;
select * from booking;
