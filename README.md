# BookMyShow & Food Delivery Databases (MySQL)

Two relational databases I designed while practising SQL: one for a movie ticket booking app and one for a food delivery app. Each script creates the tables, links them with primary and foreign keys, and loads sample data.

All names, emails, phone numbers and transactions are made-up sample data.

## 1. Movie ticket booking (`bookmyshow.sql`)

| Table | What it stores | Linked to |
|---|---|---|
| users | Customers | - |
| movies | Language, genre, duration, rating | - |
| theatres | Theatre name and city | - |
| shows | Date, time, ticket price | movies, theatres |
| booking | Amount and booking status | users, shows |

## 2. Food delivery (`food_delivery.sql`)

| Table | What it stores | Linked to |
|---|---|---|
| customers | Customer details | - |
| restaurants | Restaurant details | - |
| menu | Items, price, availability | restaurants |
| delivery_partners | Partner, vehicle, availability | - |
| orders | Order status and total | customers, restaurants, delivery_partners |
| order_items | Items and quantity per order | orders, menu |
| payments | Method, status, transaction ID | orders |
| reviews | Ratings and comments | customers, restaurants |

## How to run

Open each file in MySQL Workbench and run the whole script.

## Skills used

MySQL, database design, primary and foreign keys, unique constraints, data types, inserting data