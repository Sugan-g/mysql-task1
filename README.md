## Simple E-Commerce Database (MySQL)

This project demonstrates how to design and manage a simple e-commerce system using MySQL.  
It includes database creation, normalization, sample data, and SQL queries for common business use cases.

---

## Features

- Create and manage customers, orders, and products.
- Insert sample data for testing.
- Run queries for reports and analysis.
- Normalize database with order_items table.
- Includes aggregations, joins, and updates.

---

## Database Setup

```sql
-- Create database
CREATE DATABASE ecommerce;

-- Use the database
USE ecommerce;


-- entity releationship
customers -> orders -> order_items -> products

```
