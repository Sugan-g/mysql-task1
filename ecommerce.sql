--1. create  the database 
CREATE DATABASE ecommerce;
 -- swith to the ecommerce database 
USE ecommerce;

-- 2. Create customers table 

CREATE TABLE customers(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    address VARCHAR(255) 
     
);
-- 3. create products orders 

CREATE TABLE orders(
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE  NOT NULL,
    total_amount DECIMAL(10,2)  
    FOREIGN KEY  customer_id REFERENCES  customers(id)
);
-- 4. create products table 

CREATE TABLE products(
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2)  NOT NULL,
    description TEXT    
);

--5. insert customers table data 

INSERT INTO customers (name,email,address) VALUES 
('John','john.doe@example.com','123 Main St'),
('Jane','jane.smith@example.com','1456 Oak Ave'),
('Peter','peter.jones@example.com','Someplace');

-- 6. insert orders table data 

INSERT INTO orders (customer_id,order_date,total_amount) VALUES 
(1,CURDATE()-INTERVAL 5 DAY,100.00),
(2,CURDATE()-INTERVAL 20 DAY,150.00),
(3,CURDATE()-INTERVAL 40 DAY,200.00),
(1,CURDATE()-INTERVAL 10 DAY,500.00);


-- 7. insert products table data 

INSERT INTO products (name,price,description) VALUES 
('Product A',20.00,'High quality product A'),
('Product B',30.00,'Premium product B'),
('Product C',40.00,'Affordable product C'),
('Product D',50.00,'Low cast product D');

--Queries
--1. Retrieve all customers who have placed an order in the last 30 days
  
   select c.name ,c.email.c.address from customer_id c left join orders o on c.id =o.customer_id where
   o.order_date >= CURDATE() - INTERVAL 30 DAY;

   -- 2. Get the total amount of all orders placed by each customer.

 select c.name ,SUM(o.total_amount) as amount from customer_id c left join orders o on c.id =o.customer_id
 group by c.id,c.name;

 -- 3. Update the price of Product C to 45.00.

 update products set price=45.00 where name='Product C';

 -- 4. Add a new column discount to the products table.

 ALTER TABLE products
 ADD COLUMN discount DECIMAL (5,2) DEFAULT 0.00;

 -- 5. Retrieve the top 3 products with the highest price.
 select * from products order by price desc limit 3;

 --6. Get the names of customers who have ordered Product A.
 -- normalize the order_items table 
 select distinct c.name from customers c inner join orders o on c.id = o.customer_id
 inner join order_items oi on oi.order_id =o.id
 inner join products p on oi.product_id = p.id 
 where p.name ='Product A';

 --7. Join the orders and customers tables to retrieve the customer's name and order date for each order. 

 select c.name,o.order_date from orders o inner join customers c on o.customer_id = c.id ;

 --8. Retrieve the orders with a total amount greater than 150.00.
 select * from orders where total_amount > 150.00;

 --- 9. Normalize the database by creating a separate table for order items and updating the orders 
 --table to reference the order_items table.

 CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL (10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id),

 )
-- insert data for order items 
INSERT INTO order_items() VALUES 
(1,1,2,30.00), -- order 1 has 2x PRoduct A
(1,2,1,50.00), -- order 1 has 1x PRoduct B
(2,3,4,45.00), -- order 2 has 4x PRoduct C
(3,4,2,70.00), -- order 3 has 2x PRoduct D
(4,1,3,30.00), -- order 4 has 3x PRoduct A

-- 10. Retrieve the average total of all orders.

select AVG(total_amount) as avg_order_total from orders;