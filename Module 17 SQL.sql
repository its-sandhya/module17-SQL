#BASICS
-- 1. Create a table called employees with the following structure
--  emp_id (integer, should not be NULL and should be a primary key)
--  emp_name (text, should not be NULL)
--  age (integer, should have a check constraint to ensure the age is at least 18)
--  email (text, should be unique for each employee)
--  salary (decimal, with a default value of 30,000).
--  Write the SQL query to create the above table with all constraints.
USE pwskill;
DROP TABLE IF EXISTS employees;
CREATE TABLE employees(
emp_id INT NOT NULL PRIMARY KEY,
emp_name VARCHAR(50) NOT NULL,
age INT CHECK (age>=18),
email VARCHAR(50) UNIQUE,
salary DECIMAL(10,2) DEFAULT 30000.00
);
INSERT INTO employees(emp_id, emp_name, age, email)
VALUES (1, 'Alice', 25, 'alice@example.com');
SELECT * FROM employees;

--  2. Explain the purpose of constraints and how they help maintain data integrity in a database.
-- Provide examples of common types of constraints.

-- Constraints are rules used in a database to make sure the data is correct and meaningful.
-- They help keep the data clean, accurate, and safe from mistakes.
-- Constraints Help by:
-- 1. They stop wrong data from being saved (like age below 0).
-- 2. They avoid duplicate entries (like same email twice).
-- 3. They make sure tables are connected properly (like linking employees to departments).
-- 4. They make sure important fields are filled (like name should not be empty).

-- Types of Constraints (with Examples):
-- PRIMARY KEY – Gives each row a unique ID.
-- Example: emp_id INT PRIMARY KEY
-- FOREIGN KEY – Links one table to another.
-- Example: dept_id INT REFERENCES departments(id)
-- UNIQUE – Makes sure all values in a column are different.
-- Example: email VARCHAR(100) UNIQUE
-- NOT NULL – Makes sure a column cannot be empty.
-- Example: name VARCHAR(50) NOT NULL
-- CHECK – Sets a rule for valid data.
-- Example: age INT CHECK (age >= 18)
-- DEFAULT – Gives a value if nothing is entered.
-- Example: salary DECIMAL DEFAULT 30000.00

 -- 3.Why would you apply the NOT NULL constraint to a column? Can a primary key contain NULL values?
-- Justify your answer.

-- No, a primary key cannot have NULL values.
-- This is because:
-- A primary key uniquely identifies each row.
-- NULL means “unknown” or “no value”, which cannot be used to identify a row.
-- Also, each row must have a value in the primary key column (so it must be NOT NULL automatically).

--  4. Explain the steps and SQL commands used to add or remove constraints on an existing table. Provide an 
-- example for both adding and removing a constraint.

-- In SQL, we can add or remove constraints from an existing table
--  using the ALTER TABLE command...followed by ADD or DROP CONSTRAINT.
-- The NOT NULL and DEFAULT constraint is handled differently —
-- we don’t use ADD or DROP, but we MODIFY the column instead.
USE pwskill;
ALTER TABLE employees
MODIFY email VARCHAR(100) NOT NULL;
SELECT * FROM employees;

ALTER TABLE students
ADD CONSTRAINT unique_phone UNIQUE (phone);
ALTER TABLE students
DROP CONSTRAINT unique_phone;
SELECT * FROM  students;

--  5. Explain the consequences of attempting to insert, update, or delete data in a way that violates constraints. 
-- Provide an example of an error message that might occur when violating a constraint.

-- When we try to insert, update, or delete data that breaks a constraint, 
-- the database will reject the action and show an error message.
-- This helps protect data integrity and prevents wrong or harmful data from entering the system.
-- Error message can be like: ERROR 1048 (23000): Column 'name' cannot be null,
-- when try to Violating NOT NULL constraint.

--  6. You created a products table without constraints as follows:
--  CREATE TABLE products (
--  product_id INT,
--  product_name VARCHAR(50),
--  price DECIMAL(10, 2));
--  Now, you realise that
--  The product_id should be a primary key
--  The price should have a default value of 50.00
USE pwskill;

CREATE TABLE products (
  product_id INT,
  product_name VARCHAR(50),
  price DECIMAL(10, 2)
);
SELECT * FROM  products;
ALTER TABLE products
ADD CONSTRAINT  key_product_id PRIMARY KEY (product_id);
ALTER TABLE products
MODIFY price DECIMAL(10,2) DEFAULT 50.00;

--  7. You have two tables:

DROP TABLE IF EXISTS student;
DROP TABLE IF EXISTS class;

USE pwskill;

CREATE TABLE class (
    class_id INT PRIMARY KEY,
    class_name VARCHAR(50)
);
INSERT INTO class (class_id, class_name) VALUES
(101, 'Math'),
(102, 'Science'),
(103, 'History');

CREATE TABLE student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    class_id INT,
    FOREIGN KEY (class_id) REFERENCES class(class_id)
);
INSERT INTO student (student_id, student_name, class_id) VALUES
(1, 'Alice', 101),
(2, 'Bob', 102),
(3, 'Charlie', 101);
SELECT * FROM class;
SELECT * FROM student;
-- Write a query to fetch the student_name and class_name for each student using an INNER JOIN.
SELECT 
    student.student_name,
    class.class_name
FROM 
    student
INNER JOIN 
    class ON student.class_id = class.class_id;

-- 8. Consider the following three tables:
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
USE pwskill;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT
);
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    order_id INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO orders VALUES
(1, '2024-01-01', 101),
(2, '2024-01-03', 102);

INSERT INTO customers VALUES
(101, 'Alice'),
(102, 'Bob');

INSERT INTO products VALUES
(1, 'Laptop', 1),
(2, 'Phone', NULL);

SELECT * FROM orders;
SELECT * FROM customers;
SELECT * FROM products;
SELECT product_id, product_name, order_id FROM products;

 -- Write a query that shows all order_id, customer_name, and product_name, ensuring that all products are 
-- listed even if they are not associated with an order 
-- Hint: (use INNER JOIN and LEFT JOIN).
SELECT orders.order_id, 
customers.customer_name, 
products.product_name
FROM
products
LEFT JOIN orders ON products.order_id = orders.order_id
LEFT JOIN customers ON orders.customer_id = customers.customer_id;

-- 9. Given the following tables:
DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS products;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100)
);

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    amount INT,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO products VALUES
(101, 'Laptop'),
(102, 'Phone');

INSERT INTO sales VALUES
(1, 101, 500),
(2, 102, 300),
(3, 101, 700);

SELECT * FROM products;
SELECT * FROM sales;
-- Write a query to find the total sales amount for each product using an INNER JOIN and the SUM() function.
SELECT 
    p.product_id,
    p.product_name,
    SUM(s.amount) AS total_sales
FROM 
    products p
INNER JOIN 
    sales s ON p.product_id = s.product_id
GROUP BY 
    p.product_id, p.product_name;

-- 10. You are given three tables:
DROP TABLE IF EXISTS order_details;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
USE pwskill;

CREATE TABLE order_details (
    order_id INT,
    product_id INT,
    quantity INT,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO order_details VALUES
(1, 101, 2),
(1, 102, 1),
(2, 101, 3);

INSERT INTO customers VALUES
(1, 'Alice'),
(2, 'Bob');

INSERT INTO orders VALUES
(1, '2024-01-02', 1),
(2, '2024-01-05', 2);

SELECT * FROM order_details;
SELECT * FROM customers;
SELECT * FROM orders;
--  Write a query to display the order_id, customer_name, and the quantity of products ordered by each 
-- customer using an INNER JOIN between all three tables.
--  Note - The above-mentioned questions don't require any dataset.
SELECT 
    od.order_id,
    c.customer_name,
    od.quantity
FROM 
    order_details od
INNER JOIN 
    orders o ON od.order_id = o.order_id
INNER JOIN 
    customers c ON o.customer_id = c.customer_id;
# SQL COMMANDS
--  1-Identify the primary keys and foreign keys in maven movies db. Discuss the differences
-- Primary Key: Ensures each row in the table is unique (e.g., actor_id, film_id, customer_id).
-- Foreign Key: Creates a link between two tables by referencing a primary key (e.g., film_actor.actor_id refers to actor.actor_id)

--  2- List all details of actors
USE sakila;
SELECT * FROM actor;

--  3 -List all customer information from DB.
SELECT * FROM customer;

--  4 -List different countries.
SELECT DISTINCT country_id, country 
FROM country;

--  5 -Display all active customers.
SELECT * FROM customer
WHERE active=1;

--  6 -List of all rental IDs for customer with ID 1.
USE sakila;
SELECT rental_id FROM rental
WHERE customer_id = 1;

--  7 - Display all the films whose rental duration is greater than 5 .
USE sakila;
SELECT f.title,
       DATEDIFF(r.return_date, r.rental_date) AS duration
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
WHERE DATEDIFF(r.return_date, r.rental_date) > 5;

--  8 - List the total number of films whose replacement cost is greater than $15 and less than $20.

USE sakila; 
SELECT title, replacement_cost FROM film
WHERE replacement_cost > 15 AND replacement_cost< 20;
-- BETWEEN does include both boundary values.
-- WHERE with > and < exclude

--  9 - Display the count of unique first names of actors.
USE sakila;
SELECT actor_id, first_name, COUNT(*) AS total_actors
FROM actor
GROUP BY actor_id, first_name;

--  10- Display the first 10 records from the customer table .
USE sakila;
SELECT* FROM customer
LIMIT 10;

--  11 - Display the first 3 records from the customer table whose first name starts with ‘b’.
USE sakila;
SELECT* FROM customer
WHERE first_name LIKE 'B%' 
LIMIT 3;

--  12 -Display the names of the first 5 movies which are rated as ‘G’.
USE sakila;
SELECT film_id, title FROM film
WHERE rating='G'
LIMIT 5;

--  13-Find all customers whose first name starts with "a".
USE sakila;
SELECT customer_id, first_name FROM customer
WHERE first_name like'a%';

--  14- Find all customers whose first name ends with "a".
USE sakila;
SELECT customer_id, first_name FROM customer
WHERE first_name like'%a';

--  15- Display the list of first 4 cities which start and end with ‘a’ .
USE sakila;
SELECT city_id, city FROM city
WHERE city like'a%a'
LIMIT 4;

--  16- Find all customers whose first name have "NI" in any position.
USE sakila;
SELECT customer_id, first_name FROM customer
WHERE LOWER(first_name) like'%ni%';
--  17- Find all customers whose first name have "r" in the second position .
USE sakila;
SELECT customer_id, first_name FROM customer
WHERE LOWER(first_name) like'_r%';

--  18 - Find all customers whose first name starts with "a" and are at least 5 characters in length.
USE sakila;
SELECT customer_id, first_name FROM customer
WHERE LOWER(first_name) like'a____%';

--  19- Find all customers whose first name starts with "a" and ends with "o".
USE sakila;
SELECT customer_id, first_name FROM customer
WHERE LOWER(first_name) like'a%o';

--  20 - Get the films with pg and pg-13 rating using IN operator.
USE sakila;
SELECT title, rating
FROM film
WHERE rating IN ('PG', 'PG-13');

--  21 - Get the films with length between 50 to 100 using between operator.
USE sakila;
SELECT film_id, title
FROM film
WHERE length BETWEEN 50 AND 100;

--  22 - Get the top 50 actors using limit operator.
USE Sakila;
SELECT actor_id, first_name
FROM actor
LIMIT 50;

--  23 - Get the distinct film ids from inventory table.
USE Sakila;
SELECT DISTINCT film_id
FROM inventory;

#Functions
#Basic Aggregate Functions:
-- Question 1:
--  Retrieve the total number of rentals made in the Sakila database.
--  Hint: Use the COUNT() function.
USE Sakila;
SELECT COUNT(*) AS total_rentals
FROM rental;

--  Question 2:
--  Find the average rental duration (in days) of movies rented from the Sakila database.
--  Hint: Utilize the AVG() function.
USE Sakila;
SELECT AVG(DATEDIFF(return_date, rental_date)) AS avg_rental_duration
FROM rental;

# String Functions:
--  Question 3:
--  Display the first name and last name of customers in uppercase.
--  Hint: Use the UPPER () function.
USE sakila;
SELECT UPPER(first_name) AS first_name_upper,
       UPPER(last_name) AS last_name_upper
FROM customer;

--  Question 4:
--  Extract the month from the rental date and display it alongside the rental ID.
--  Hint: Employ the MONTH() function.
USE sakila;
SELECT rental_id, MONTH (rental_date) AS rental_month
FROM rental;

# GROUP BY:
--  Question 5:
--  Retrieve the count of rentals for each customer (display customer ID and the count of rentals).
--  Hint: Use COUNT () in conjunction with GROUP BY.
USE sakila;
SELECT customer_id, COUNT(rental_id) AS total_rentals
FROM rental
GROUP BY customer_id;

--  Question 6:
--  Find the total revenue generated by each store.
--  Hint: Combine SUM() and GROUP BY.
USE sakila;
SELECT c.store_id, SUM(p.amount) AS total_amount
FROM payment p 
JOIN customer c ON p.customer_id= c.customer_id
GROUP BY c.store_id;

--  Question 7:
--  Determine the total number of rentals for each category of movies.
--  Hint: JOIN film_category, film, and rental tables, then use cOUNT () and GROUP BY.
USE sakila;
SELECT 
    c.name AS category_name,
    COUNT(r.rental_id) AS total_rentals
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
JOIN film f ON fc.film_id = f.film_id
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY c.category_id, c.name
ORDER BY total_rentals DESC;

--  Question 8:
--  Find the average rental rate of movies in each language.
--  Hint: JOIN film and language tables, then use AVG () and GROUP BY.
USE sakila;
SELECT l.name AS language_name,
AVG(f.rental_rate) AS avg_rental_rate
FROM language l
JOIN film f ON l.language_id= f.language_id
GROUP BY l.language_id, l.name
ORDER BY language_name DESC;

# Joins
--  Questions 9 -
--  Display the title of the movie, customer's first name, and last name who rented it.
--  Hint: Use JOIN between the film, inventory, rental, and customer tables.
USE sakila;
SELECT f.title, c.first_name, c.last_name 
FROM film f
JOIN inventory i ON i.film_id= f.film_id
JOIN rental r ON r.inventory_id=i.inventory_id
JOIN customer c ON c.customer_id= r.customer_id;

--  Question 10:
--  Retrieve the names of all actors who have appeared in the film "Gone with the Wind."
--  Hint: Use JOIN between the film actor, film, and actor tables.
USE sakila;
SELECT a.first_name, a.last_name, f.title
FROM actor a
JOIN film_actor fa ON a.actor_id= fa.actor_id
JOIN film f ON f.film_id= fa.film_id
WHERE f.title LIKE'%Gone%';

--  Question 11:
--  Retrieve the customer names along with the total amount they've spent on rentals.
--  Hint: JOIN customer, payment, and rental tables, then use SUM() and GROUP BY.
USE sakila;
SELECT c.first_name, c.last_name, SUM(p.amount) AS total_spent
FROM customer c
JOIN payment p ON p.customer_id= c.customer_id
JOIN rental r ON r.rental_id = p.rental_id
GROUP BY c.customer_id;

--  Question 12:
--  List the titles of movies rented by each customer in a particular city (e.g., 'London').
--  Hint: JOIN customer, address, city, rental, inventory, and film tables, then use GROUP BY.
USE sakila;
SELECT f.title, cus.first_name, cus.last_name, c.city
FROM film f
JOIN inventory i ON i. film_id= f.film_id
JOIN rental r ON r.inventory_id= i.inventory_id
JOIN customer cus ON cus.customer_id= r.customer_id
JOIN address a ON a.address_id= cus.address_id
JOIN city c on c.city_id= a.city_id
WHERE c.city = 'London'
GROUP BY f.title, cus.first_name, cus.last_name, c.city, cus.customer_id
ORDER BY cus.first_name, f.title;

# Advanced Joins and GROUP BY:
--  Question 13:
--  Display the top 5 rented movies along with the number of times they've been rented.
--  Hint: JOIN film, inventory, and rental tables, then use COUNT () and GROUP BY, and limit the results.
USE sakila;
SELECT f.title, COUNT(*) AS rental_count
FROM film f
JOIN inventory i ON i. film_id = f.film_id
JOIN rental r ON r.inventory_id= i. inventory_id
GROUP BY f.title
LIMIT 5;

--  Question 14:
--  Determine the customers who have rented movies from both stores (store ID 1 and store ID 2).
--  Hint: Use JOINS with rental, inventory, and customer tables and consider COUNT() and GROUP BY
USE sakila;
SELECT c.customer_id, c.first_name, c.last_name
FROM customer c
JOIN rental r ON r.customer_id= c.customer_id
JOIN inventory i ON i. inventory_id= r.inventory_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(DISTINCT i.store_id) = 2;
# Windows Function:
--  1. Rank the customers based on the total amount they've spent on rentals.
USE sakila;
SELECT customer_id,
CONCAT(first_name, ' ', last_name) AS full_name,
total_spent,
RANK() OVER (ORDER BY total_spent DESC) AS ranks
FROM (SELECT
        c.customer_id, c.first_name, c.last_name,
        SUM(p.amount) AS total_spent
    FROM customer c
    JOIN payment p ON c.customer_id = p.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name)
AS customer_totals;

--  2. Calculate the cumulative revenue generated by each film over time.
USE sakila;
SELECT f.film_id, f.title, p.payment_date,
SUM(p.amount) OVER (PARTITION BY f.film_id
ORDER BY p.payment_date
 ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_revenue
FROM film f
JOIN inventory i ON i.film_id= f.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
JOIN payment p ON r.rental_id = p.rental_id
ORDER BY f.film_id, p.payment_date;

--  3. Determine the average rental duration for each film, considering films with similar lengths.
USE sakila;
SELECT f.length, f.title,
AVG(DATEDIFF(r.return_date, r.rental_date)) OVER (PARTITION BY f.length) AS avg_rental_days_same_length
FROM rental r
JOIN inventory i ON r.inventory_id= i.inventory_id
JOIN film f ON f.film_id=i.film_id
ORDER BY f.title, f.length;

--  4. Identify the top 3 films in each category based on their rental counts.
USE sakila;
SELECT category_name, film_title, rental_count
FROM(
SELECT
c.name AS category_name, f.title AS film_title,
COUNT(r.rental_id) AS rental_count,
RANK() OVER(PARTITION BY c.name ORDER BY COUNT(r.rental_id) DESC) AS rank_in_category
FROM category c
JOIN film_category fc ON c.category_id= fc.category_id
JOIN film f ON f.film_id= fc.film_id
JOIN inventory i ON i.film_id= f.film_id
JOIN rental r ON r.inventory_id= i.inventory_id
GROUP BY c.name , f.title) AS ranked_films
WHERE rank_in_category <= 3
ORDER BY c.name, rental_count;

--  5. Calculate the difference in rental counts between each customer's total rentals and the average rentals
--  across all customers.
USE sakila;
SELECT customer_id,
       total_rentals,
       average_rentals,
       total_rentals - average_rentals AS difference
FROM(
SELECT customer_id, COUNT(*) as total_rentals, 
AVG(COUNT(*)) OVER () AS average_rentals
FROM rental
GROUP BY customer_id) derived_table;

--  6. Find the monthly revenue trend for the entire rental store over time.
USE sakila;
SELECT YEAR(r.rental_date) AS year,
    MONTH(r.rental_date) AS month,
    SUM(p.amount) AS monthly_revenue,
    SUM(SUM(p.amount)) OVER (ORDER BY YEAR(r.rental_date), MONTH(r.rental_date)) AS running_revenue
FROM rental r
JOIN payment p ON p.rental_id= r.rental_id
GROUP BY year, month
ORDER BY year, month;

--  7. Identify the customers whose total spending on rentals falls within the top 20% of all customers.
USE sakila;
SELECT CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
ranked_customers.total_spend
FROM (SELECT
	  p.customer_id,
	  SUM(p.amount) AS total_spend,
	  PERCENT_RANK() OVER (ORDER BY SUM(p.amount)) AS spending_rank
FROM payment p
GROUP BY p.customer_id) AS ranked_customers
JOIN customer c ON c.customer_id= ranked_customers.customer_id
WHERE spending_rank >= 0.80
ORDER BY ranked_customers.total_spend DESC;

--  8. Calculate the running total of rentals per category, ordered by rental count.
USE sakila;
SELECT COUNT(r.rental_id) AS rental_count, c.name AS category_name,
SUM(COUNT(r.rental_id)) OVER (ORDER BY COUNT(r.rental_id) DESC
 ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS running_total
FROM category c
JOIN film_category fc ON fc.category_id= c.category_id
JOIN film f ON f.film_id= fc.film_id
JOIN inventory i ON f.film_id= i.film_id
JOIN rental r ON r.inventory_id= i.inventory_id
GROUP BY c.name
ORDER BY rental_count DESC;

--  9. Find the films that have been rented less than the average rental count for their respective categories.
USE sakila;
SELECT * FROM (
SELECT f.title AS film_title,
c.name AS category_name,
COUNT(r.rental_id) AS total_count,
AVG(COUNT(r.rental_id)) OVER (PARTITION BY c.category_id) AS avg_rental_count_per_category
FROM rental r
JOIN inventory i ON  r.inventory_id= i.inventory_id
JOIN film f ON f.film_id= i.film_id
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY f.film_id, f.title, c.category_id, c.name) AS film_stats
WHERE total_count < avg_rental_count_per_category
ORDER BY category_name, total_count;

--  10. Identify the top 5 months with the highest revenue and display the revenue generated in each month.
USE sakila;
SELECT rental_month, total_revenue FROM
(SELECT
MONTH (r.rental_date) AS rental_month,
SUM(p.amount) AS total_revenue,
RANK() OVER(ORDER BY SUM(p.amount) DESC) AS revenue_rank
FROM rental r
JOIN payment p ON p.rental_id = r.rental_id
GROUP BY rental_month) AS ranked_months
WHERE revenue_rank <= 5
ORDER BY total_revenue DESC;

# Normalisation & CTE
--  1. First Normal Form (1NF):
--                a. Identify a table in the Sakila database that violates 1NF. 
--                Explain how you would normalize it to achieve 1NF.
CREATE TABLE customer_raw (
    customer_id1 INT,
    customer_name VARCHAR(100),
    phone_numbers VARCHAR(255) -- e.g., '12345,67890' ❌ not atomic
);

-- Normalize into 1NF
CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

CREATE TABLE customer_phone (
    phone_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    phone_number VARCHAR(15),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

--  2. Second Normal Form (2NF):
--                a. Choose a table in Sakila and describe how you would determine whether it is in 2NF. 
--             If it violates 2NF, explain the steps to normalize it.
CREATE TABLE film_actor_wrong (
    film_id INT,
    actor_id INT,
    actor_name VARCHAR(100)
);

-- Corrected normalized form:
CREATE TABLE actor (
    actor_id INT PRIMARY KEY,
    actor_name VARCHAR(100)
);

CREATE TABLE film_actor (
    film_id INT,
    actor_id INT,
    PRIMARY KEY (film_id, actor_id),
    FOREIGN KEY (actor_id) REFERENCES actor(actor_id)
);
--  3. Third Normal Form (3NF):
--                a. Identify a table in Sakila that violates 3NF. Describe the transitive dependencies 
--                present and outline the steps to normalize the table to 3NF.
CREATE TABLE payment_wrong (
    payment_id INT PRIMARY KEY,
    store_id INT,
    store_address VARCHAR(255)
);

-- Fix: Move store_address to store table
CREATE TABLE store1 (
    store_id1 INT PRIMARY KEY,
    store_address VARCHAR(255)
);

CREATE TABLE payment1 (
    payment_id INT PRIMARY KEY,
    store_id INT,
    FOREIGN KEY (store_id) REFERENCES store(store_id)
);
--  4. Normalization Process:
--                a. Take a specific table in Sakila and guide through the process of normalizing 
--                it from the initial unnormalized form up to at least 2NF.
Step 1: Unnormalized
CREATE TABLE film_info_raw (
    film_id INT,
    title VARCHAR(100),
    actors VARCHAR(255),     -- 'John, Mike' ❌
    category VARCHAR(100)    -- 'Action, Drama' ❌
);

-- Step 2: 1NF - Break into atomic rows
-- Not possible in static SQL – this is just to understand
-- Instead, we create normalized versions:

-- Step 3: 2NF - Separate tables
CREATE TABLE film (
    film_id INT PRIMARY KEY,
    title VARCHAR(100)
);

CREATE TABLE actor (
    actor_id INT PRIMARY KEY,
    actor_name VARCHAR(100)
);

CREATE TABLE film_actor (
    film_id INT,
    actor_id INT
);
--  5. CTE Basics:
--                 a. Write a query using a CTE to retrieve the distinct list of actor names and
--                 the number of films they have acted in from the actor and film_actor tables.
WITH actor_film_count AS (
    SELECT 
        a.actor_id,
        CONCAT(a.first_name, ' ', a.last_name) AS actor_name,
        COUNT(fa.film_id) AS film_count
    FROM actor a
    JOIN film_actor fa ON a.actor_id = fa.actor_id
    GROUP BY a.actor_id, actor_name
)
SELECT * FROM actor_film_count;
--  6. CTE with Joins:
--                 a. Create a CTE that combines information from the film and language tables to 
--                 display the film title, language name, and rental rate.
WITH customer_revenue AS (
    SELECT 
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
        SUM(p.amount) AS total_spent
    FROM customer c
    JOIN payment p ON c.customer_id = p.customer_id
    GROUP BY c.customer_id, customer_name
)
SELECT * FROM customer_revenue;
--  7. CTE for Aggregation:
--                a. Write a query using a CTE to find the total revenue generated by 
--                each customer (sum of payments) from the customer and payment tables.
WITH CustomerRevenue AS (
    SELECT 
        p.customer_id,
        SUM(p.amount) AS total_revenue
    FROM payment p
    GROUP BY p.customer_id
)
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    cr.total_revenue
FROM CustomerRevenue cr
JOIN customer c 
    ON cr.customer_id = c.customer_id
ORDER BY cr.total_revenue DESC;

--  8. CTE with Window Functions:
--                a. Utilize a CTE with a window function to rank films based on their rental duration
--                from the film table.
WITH film_ranks AS (
    SELECT 
        film_id,
        title,
        rental_duration,
        RANK() OVER (ORDER BY rental_duration DESC) AS duration_rank
    FROM film
)
SELECT * FROM film_ranks;
--  9. CTE and Filtering:
--                a. Create a CTE to list customers who have made more than two rentals,
--                 and then join this CTE with the customer table to retrieve additional customer details.
WITH CustomerRentals AS (
    SELECT 
        r.customer_id,
        COUNT(r.rental_id) AS total_rentals
    FROM rental r
    GROUP BY r.customer_id
    HAVING COUNT(r.rental_id) > 2
)
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    cr.total_rentals
FROM CustomerRentals cr
JOIN customer c
    ON cr.customer_id = c.customer_id
ORDER BY cr.total_rentals DESC;

--  10. CTE for Date Calculations:
--                a. Write a query using a CTE to find the total number of rentals made each month,
--                considering the rental_date from the rental table.
WITH monthly_rentals AS (
    SELECT 
        DATE_FORMAT(rental_date, '%Y-%m') AS rental_month,
        COUNT(*) AS total_rentals
    FROM rental
    GROUP BY rental_month
)
SELECT * FROM monthly_rentals
ORDER BY rental_month;
--  11. CTE and Self-Join:
--                 a. Create a CTE to generate a report showing pairs of actors who have appeared in the same film 
--                 together, using the film_actor table. 
WITH actor_pairs AS (
    SELECT 
        fa1.actor_id AS actor1_id,
        fa2.actor_id AS actor2_id,
        fa1.film_id
    FROM film_actor fa1
    JOIN film_actor fa2 
        ON fa1.film_id = fa2.film_id
        AND fa1.actor_id < fa2.actor_id
)
SELECT 
    a1.first_name || ' ' || a1.last_name AS actor_1,
    a2.first_name || ' ' || a2.last_name AS actor_2,
    f.title AS common_film
FROM actor_pairs ap
JOIN actor a1 ON ap.actor1_id = a1.actor_id
JOIN actor a2 ON ap.actor2_id = a2.actor_id
JOIN film f ON ap.film_id = f.film_id
ORDER BY actor_1, actor_2, common_film;
--  12. CTE for Recursive Search:
--                 a. Implement a recursive CTE to find all employees in the staff table who report
--                  to a specific manager, considering the reports_to column.
WITH RECURSIVE staff_hierarchy AS (
    SELECT 
        staff_id,
        first_name,
        last_name,
        reports_to
    FROM staff
    WHERE staff_id = 1  -- Change this to the manager’s ID

    UNION ALL

    SELECT 
        s.staff_id,
        s.first_name,
        s.last_name,
        s.reports_to
    FROM staff s
    JOIN staff_hierarchy sh ON s.reports_to = sh.staff_id
)
SELECT * FROM staff_hierarchy;

