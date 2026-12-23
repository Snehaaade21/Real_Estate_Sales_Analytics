/* 
Real Estate Property Analytics 🏠 Analyze properties, buyers, agents, sales, 
and rentals using SQL to understand market trends, optimize pricing, 
and improve business performance.
This project reflects real-world SQL analysis performed by Real Estate Analysts,
Property Management teams, Sales Analysts, and Business Intelligence professionals 
to optimize pricing, monitor sales performance, and identify market trends.

1. Project Objective
The goal is to analyze:

🏠 Property listings
💰 Property sales
🏘️ Rental properties
👨‍💼 Agent performance
👥 Customer behavior
📍 City-wise demand
📊 Property prices
📅 Sales trends
🔄 Listing-to-sale conversion

*/

-- 2. Create Database
CREATE DATABASE real_estate_dbb;

USE real_estate_db;

-- 3. Create Agents Table

CREATE TABLE agents (
    agent_id INT PRIMARY KEY,
    agent_name VARCHAR(100),
    city VARCHAR(50),
    experience_years INT
);

-- Insert Agents

INSERT INTO agents VALUES
(101,'Amit Sharma','Mumbai',8),
(102,'Priya Singh','Delhi',6),
(103,'Rahul Mehta','Pune',10),
(104,'Sneha Patel','Bangalore',5),
(105,'Vikas Kumar','Hyderabad',7),
(106,'Neha Kapoor','Chennai',4),
(107,'Arjun Malhotra','Mumbai',9),
(108,'Pooja Nair','Pune',6),
(109,'Karan Shah','Delhi',11),
(110,'Meera Joshi','Bangalore',8);

SELECT * FROM agents;

-- 4. Create Customers Table

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    customer_type VARCHAR(20)
);

-- Insert Customers

INSERT INTO customers VALUES
(1,'Rahul Verma','Mumbai','Buyer'),
(2,'Anjali Gupta','Delhi','Tenant'),
(3,'Rohan Patel','Pune','Buyer'),
(4,'Neha Sharma','Bangalore','Tenant'),
(5,'Aakash Shah','Hyderabad','Buyer'),
(6,'Kavita Rao','Mumbai','Buyer'),
(7,'Suresh Iyer','Chennai','Tenant'),
(8,'Priyanka Das','Pune','Buyer'),
(9,'Manish Jain','Delhi','Buyer'),
(10,'Simran Kaur','Bangalore','Tenant'),
(11,'Ravi Deshmukh','Mumbai','Buyer'),
(12,'Divya Menon','Hyderabad','Tenant'),
(13,'Nitin Agarwal','Delhi','Buyer'),
(14,'Swati Kulkarni','Pune','Tenant'),
(15,'Mohit Verma','Bangalore','Buyer');

SELECT * FROM customers;

-- 5. Create Properties Table

CREATE TABLE properties (
    property_id INT PRIMARY KEY,
    property_type VARCHAR(50),
    city VARCHAR(50),
    bedrooms INT,
    listing_price DECIMAL(12,2),
    listing_date DATE,
    agent_id INT,

    FOREIGN KEY (agent_id)
        REFERENCES agents(agent_id)
);

-- 6. Insert Properties


INSERT INTO properties VALUES
(1001,'Apartment','Mumbai',2,8500000,'2025-01-05',101),
(1002,'Villa','Delhi',4,22000000,'2025-01-08',102),
(1003,'Apartment','Pune',3,9500000,'2025-01-12',103),
(1004,'Studio','Bangalore',1,4200000,'2025-01-15',104),
(1005,'Villa','Hyderabad',5,28000000,'2025-01-18',105),

(1006,'Apartment','Mumbai',3,12500000,'2025-02-02',107),
(1007,'Villa','Pune',4,18500000,'2025-02-05',103),
(1008,'Apartment','Delhi',2,7800000,'2025-02-10',109),
(1009,'Studio','Bangalore',1,3900000,'2025-02-14',110),
(1010,'Apartment','Chennai',2,6500000,'2025-02-18',106),

(1011,'Villa','Mumbai',5,35000000,'2025-03-01',101),
(1012,'Apartment','Pune',2,7200000,'2025-03-04',108),
(1013,'Apartment','Hyderabad',3,8800000,'2025-03-08',105),
(1014,'Villa','Delhi',5,32000000,'2025-03-12',109),
(1015,'Apartment','Bangalore',3,10500000,'2025-03-15',104),

(1016,'Studio','Mumbai',1,5500000,'2025-04-02',107),
(1017,'Apartment','Chennai',3,9200000,'2025-04-06',106),
(1018,'Villa','Hyderabad',4,24000000,'2025-04-10',105),
(1019,'Apartment','Pune',3,11000000,'2025-04-15',108),
(1020,'Villa','Bangalore',4,27000000,'2025-04-20',110);

SELECT * FROM properties;

-- 7. Create Transactions Table

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    property_id INT,
    customer_id INT,
    transaction_type VARCHAR(20),
    transaction_date DATE,
    sale_price DECIMAL(12,2),

    FOREIGN KEY (property_id)
        REFERENCES properties(property_id),

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- 8. Insert Transactions

INSERT INTO transactions VALUES
(5001,1001,1,'Sale','2025-02-01',8300000),
(5002,1002,2,'Rent','2025-02-03',45000),
(5003,1003,3,'Sale','2025-02-05',9200000),
(5004,1004,4,'Rent','2025-02-08',28000),
(5005,1005,5,'Sale','2025-02-12',27500000),

(5006,1006,6,'Sale','2025-03-01',12000000),
(5007,1007,8,'Sale','2025-03-10',17800000),
(5008,1008,9,'Rent','2025-03-12',35000),
(5009,1009,10,'Rent','2025-03-15',25000),
(5010,1010,7,'Rent','2025-03-20',30000),

(5011,1011,11,'Sale','2025-04-05',34000000),
(5012,1012,14,'Rent','2025-04-08',22000),
(5013,1013,12,'Sale','2025-04-12',8500000),
(5014,1014,13,'Sale','2025-04-20',31000000),
(5015,1015,15,'Sale','2025-04-25',10200000),

(5016,1016,1,'Rent','2025-05-03',27000),
(5017,1017,7,'Sale','2025-05-08',9000000),
(5018,1018,5,'Sale','2025-05-15',23500000);

select * from transactions;


/* 
9. Understand the Relationships
Our database looks like this:

AGENTS
   |
   | agent_id
   ↓
PROPERTIES
   |
   | property_id
   ↓
TRANSACTIONS
   |
   | customer_id
   ↓
CUSTOMERS
*/


-- 10. Basic Data Exploration

-- Q1. Display all properties

SELECT 
    *
FROM
    properties;

-- Q2. Display only property name/type, city and price

SELECT 
    property_type, city, listing_price
FROM
    properties;

-- 11. Total Number of Properties
SELECT 
    COUNT(*) AS total_properties
FROM
    properties;

-- 12. Total Sold Properties

SELECT 
    COUNT(DISTINCT property_id) AS total_sold_properties
FROM
    transactions
WHERE
    transaction_type = 'sale';

-- 13. Total Rental Properties

select count(distinct property_id) as total_rental_properties from transactions
where transaction_type = 'Rent';

-- 14. Total Sales Revenue

SELECT 
    SUM(sale_price) AS total_sales_revenue
FROM
    transactions
WHERE
    transaction_type = 'sale'; 

-- 15. Average Property Listing Price

SELECT 
    AVG(listing_price) AS avg_listing_price
FROM
    properties;

-- 16. Most Expensive Property

SELECT 
    *
FROM
    properties
ORDER BY listing_price DESC
LIMIT 1;


-- 17. Most Expensive Property Using MAX


SELECT 
    *
FROM
    properties
WHERE
    listing_price = (SELECT 
            MAX(listing_price)
        FROM
            properties);

-- 18. Cheapest Property

SELECT 
    *
FROM
    properties
WHERE
    listing_price = (SELECT 
            MIN(listing_price)
        FROM
            properties);

-- 19. Properties by City

SELECT 
    city, COUNT(*) AS total_properties
FROM
    properties
GROUP BY city
ORDER BY total_properties DESC;

-- 20. Average Property Price by City

SELECT 
    city, AVG(listing_price) AS avg_property_price
FROM
    properties
GROUP BY city
ORDER BY avg_property_price DESC;


-- 21. Highest Average Property Price City

SELECT 
    city, ROUND(AVG(listing_price), 2) AS avg_property_price
FROM
    properties
GROUP BY city
ORDER BY avg_property_price DESC
LIMIT 1;

-- 22. Properties Above Average Price

SELECT 
    *
FROM
    properties
WHERE
    listing_price > (SELECT 
            AVG(listing_price)
        FROM
            properties);

-- 23. Property Price Category Using CASE
-- >= ₹2 Crore     → Luxury
-- >= ₹1 Crore     → Premium
-- < ₹1 Crore      → Affordable

SELECT 
    property_id,
    property_type,
    city,
    listing_price,
    CASE
        WHEN listing_price >= 20000000 THEN 'Luxury'
        WHEN listing_price >= 10000000 THEN 'Premium'
        ELSE 'Affordable'
    END AS price_category
FROM
    properties;

-- 24. Count Properties by Price Category

SELECT 
    price_category, COUNT(*) AS total_properties
FROM
    (SELECT 
        CASE
                WHEN listing_price >= 20000000 THEN 'Luxury'
                WHEN listing_price >= 10000000 THEN 'Premium'
                ELSE 'Affordable'
            END AS price_category
    FROM
        properties) t
GROUP BY price_category;


-- 25. INNER JOIN — Property + Agent

SELECT 
    p.property_id,
    p.property_type,
    p.city,
    p.listing_price,
    a.agent_name
FROM
    properties p
        INNER JOIN
    agents a ON p.agent_id = a.agent_id; 


-- 26. Property + Agent + Transaction

SELECT 
    p.property_id,
    p.property_type,
    p.city,
    a.agent_name,
    t.transaction_type,
    t.transaction_date,
    t.sale_price
FROM
    properties p
        INNER JOIN
    agents a ON p.agent_id = a.agent_id
        INNER JOIN
    transactions t ON p.property_id = t.property_id;


-- 27. Property + Customer + Agent

SELECT 
    p.property_id,
    p.property_type,
    p.city,
    c.customer_name,
    c.customer_type,
    a.agent_name,
    t.transaction_type,
    t.sale_price
FROM
    transactions t
        INNER JOIN
    properties p ON t.property_id = p.property_id
        INNER JOIN
    customers c ON t.customer_id = c.customer_id
        INNER JOIN
    agents a ON p.agent_id = a.agent_id;


-- 28. LEFT JOIN — Find Unsold Properties

SELECT 
    p.property_id, p.property_type, p.city, p.listing_price
FROM
    properties p
        LEFT JOIN
    transactions t ON p.property_id = t.property_id
WHERE
    t.transaction_id IS NULL;


--  29. Agent-wise Property Count

SELECT 
    a.agent_id,
    a.agent_name,
    COUNT(p.property_id) AS total_properties
FROM
    agents a
        LEFT JOIN
    properties p ON a.agent_id = p.agent_id
GROUP BY a.agent_id , a.agent_name
ORDER BY total_properties DESC;

-- 30. Top Performing Agents by Sales Revenue

SELECT 
    a.agent_name, SUM(t.sale_price) AS total_revenue
FROM
    transactions t
        INNER JOIN
    properties p ON t.property_id = p.property_id
        INNER JOIN
    agents a ON p.agent_id = a.agent_id
WHERE
    t.transaction_type = 'Sale'
GROUP BY a.agent_id , a.agent_name
ORDER BY total_revenue DESC;

-- 31. Top Agent  Revenue

SELECT 
    a.agent_name, SUM(t.sale_price) AS total_revenue
FROM
    transactions t
        INNER JOIN
    properties p ON t.property_id = p.property_id
        INNER JOIN
    agents a ON p.agent_id = a.agent_id
WHERE
    t.transaction_type = 'Sale'
GROUP BY a.agent_id , a.agent_name
ORDER BY total_revenue DESC
LIMIT 1;

-- 32. Revenue by City

SELECT 
    p.city, SUM(t.sale_price) AS total_revenue
FROM
    transactions t
        INNER JOIN
    properties p ON t.property_id = p.property_id
WHERE
    t.transaction_type = 'Sale'
GROUP BY p.city
ORDER BY total_revenue DESC;

-- 33. Revenue by Property Type

SELECT 
    p.property_type, SUM(t.sale_price) AS total_revenue
FROM
    transactions t
        INNER JOIN
    properties p ON t.property_id = p.property_id
WHERE
    t.transaction_type = 'Sale'
GROUP BY p.property_type
ORDER BY total_revenue DESC;

-- 34. Number of Sales by Property Type

SELECT 
    p.property_type, COUNT(*) AS total_sales
FROM
    transactions t
        INNER JOIN
    properties p ON t.property_id = p.property_id
WHERE
    t.transaction_type = 'Sale'
GROUP BY p.property_type
ORDER BY total_sales DESC;

-- 35. Average Selling Price

SELECT 
    ROUND(AVG(sale_price), 2) AS avg_selling_price
FROM
    transactions
WHERE
    transaction_type = 'Sale';

-- 36. Average Rent

SELECT 
    ROUND(AVG(sale_price), 2) AS avg_monthly_rent
FROM
    transactions
WHERE
    transaction_type = 'Rent';

-- 37. Highest Selling Property

SELECT 
    p.property_id, p.property_type, p.city, t.sale_price
FROM
    transactions t
        INNER JOIN
    properties p ON t.property_id = p.property_id
WHERE
    t.transaction_type = 'Sale'
ORDER BY t.sale_price DESC
LIMIT 1;

-- 38. Average Bedrooms Sold

SELECT 
    ROUND(AVG(p.bedrooms), 2) AS avg_bedrooms_sold
FROM
    transactions t
        INNER JOIN
    properties p ON t.property_id = p.property_id
WHERE
    t.transaction_type = 'Sale';

-- 39. Monthly Sales Trend

SELECT 
    DATE_FORMAT(transaction_date, '%Y-%m') AS month,
    COUNT(*) AS total_sales,
    SUM(sale_price) AS monthly_revenue
FROM
    transactions
WHERE
    transaction_type = 'Sale'
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY month;

-- 40. Property Listing Trend

SELECT 
    DATE_FORMAT(listing_date, '%Y-%m') AS month,
    COUNT(*) AS properties_listed
FROM
    properties
GROUP BY DATE_FORMAT(listing_date, '%Y-%m')
ORDER BY month;


-- 41. Property Demand by City

SELECT 
    p.city, COUNT(*) AS total_transactions
FROM
    transactions t
        INNER JOIN
    properties p ON t.property_id = p.property_id
GROUP BY p.city
ORDER BY total_transactions DESC;



-- 42. Highest Demand City

SELECT 
    p.city, COUNT(*) AS total_transactions
FROM
    transactions t
        INNER JOIN
    properties p ON t.property_id = p.property_id
GROUP BY p.city
ORDER BY total_transactions DESC
LIMIT 1;


SELECT 
    t.transaction_id,
    t.transaction_type,
    t.transaction_date,
    t.sale_price,
    p.property_id,
    p.property_type,
    p.city AS property_city,
    p.bedrooms,
    p.listing_price,
    p.listing_date,
    a.agent_name,
    c.customer_name,
    c.customer_type
FROM
    transactions t
        JOIN
    properties p ON t.property_id = p.property_id
        JOIN
    agents a ON p.agent_id = a.agent_id
        JOIN
    customers c ON t.customer_id = c.customer_id;

/* REAL ESTATE ANALYTICS
                         │
        ┌────────────────┼────────────────┐
        ↓                ↓                ↓
    Properties         Agents          Customers
        │                │                │
        └────────────────┼────────────────┘
                         ↓
                   Transactions
                         │
                         ↓
                  SQL Analysis
                         │
       ┌─────────────────┼─────────────────┐
       ↓                 ↓                 ↓
   Sales Analysis    Agent Analysis    Market Analysis
       │                 │                 │
       ↓                 ↓                 ↓
 Revenue             Top Agent        Demand City
 Avg Price           Conversion       Price Trends
 Selling Time        Sales            Property Trends
       │                 │                 │
       └─────────────────┼─────────────────┘
                         ↓
                  Executive Dashboard
                  
*/
