-- =====================================================
-- E-Commerce Sales & Customer Analytics
-- Database Schema
-- =====================================================

CREATE DATABASE IF NOT EXISTS ecommerce_sales;

USE ecommerce_sales;


-- =====================================================
-- 1. Regions
-- =====================================================

CREATE TABLE IF NOT EXISTS regions (
    region_id INT PRIMARY KEY,
    region_name VARCHAR(50) NOT NULL
);


-- =====================================================
-- 2. Customers
-- =====================================================

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(100),
    region_id INT,
    
    CONSTRAINT fk_customers_region
        FOREIGN KEY (region_id)
        REFERENCES regions(region_id)
);


-- =====================================================
-- 3. Products
-- =====================================================

CREATE TABLE IF NOT EXISTS products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2),
    region_id INT,
    cost_price DECIMAL(10,2),

    CONSTRAINT fk_products_region
        FOREIGN KEY (region_id)
        REFERENCES regions(region_id)
);


-- =====================================================
-- 4. Orders
-- =====================================================

CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(30),

    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);


-- =====================================================
-- 5. Order Items
-- =====================================================

CREATE TABLE IF NOT EXISTS order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),

    CONSTRAINT fk_order_items_order
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    CONSTRAINT fk_order_items_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);