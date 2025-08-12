create database cust10_db;
use cust10_db;

CREATE TABLE customers0 (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100)
);


CREATE TABLE orders0 (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(100),
    FOREIGN KEY (customer_id) REFERENCES customers0(customer_id)
);
CREATE TABLE products0(
	name varchar(100),
    price int,
    category varchar(100) );


INSERT INTO customers0 VALUES 
(1, 'daanu'), (2, 'krishna'), (3, 'radha');

INSERT INTO orders0 VALUES
(201, 1, 'Laptop'), (202, 1, 'Mouse'), (203, 2, 'Keyboard');

INSERT INTO products0 VALUES
('tv',1000,'smart'), ('watch',400,'normal'), ('mobile',2000,'smart');



SELECT name, price
FROM products0
WHERE price = (SELECT MAX(price) FROM products0);


SELECT name
FROM customers0
WHERE customer_id IN (SELECT customer_id FROM orders0);


SELECT c.name
FROM customers0 c
WHERE EXISTS (
    SELECT 1
    FROM orders0 o
    WHERE o.customer_id = c.customer_id
);


SELECT name, price, category
FROM products0 p
WHERE price > (
    SELECT AVG(price)
    FROM products0
    WHERE category = p.category
);
