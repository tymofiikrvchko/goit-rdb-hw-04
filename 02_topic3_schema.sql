DROP DATABASE IF EXISTS goit_rdb_hw_03;
CREATE DATABASE goit_rdb_hw_03;
USE goit_rdb_hw_03;

CREATE TABLE categories (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE customers (
    id INT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    contact VARCHAR(100),
    address VARCHAR(150),
    city VARCHAR(80),
    postal_code VARCHAR(20),
    country VARCHAR(80)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    last_name VARCHAR(80) NOT NULL,
    first_name VARCHAR(80) NOT NULL,
    birthdate DATE,
    photo VARCHAR(100),
    notes TEXT
);

CREATE TABLE shippers (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(50)
);

CREATE TABLE suppliers (
    id INT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    contact VARCHAR(100),
    address VARCHAR(150),
    city VARCHAR(80),
    postal_code VARCHAR(20),
    country VARCHAR(80),
    phone VARCHAR(50)
);

CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    supplier_id INT NOT NULL,
    category_id INT NOT NULL,
    unit VARCHAR(100),
    price DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_products_suppliers
        FOREIGN KEY (supplier_id)
        REFERENCES suppliers(id),
    CONSTRAINT fk_products_categories
        FOREIGN KEY (category_id)
        REFERENCES categories(id)
);

CREATE TABLE orders (
    id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    employee_id INT NOT NULL,
    `date` DATE NOT NULL,
    shipper_id INT NOT NULL,
    CONSTRAINT fk_orders_customers
        FOREIGN KEY (customer_id)
        REFERENCES customers(id),
    CONSTRAINT fk_orders_employees
        FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id),
    CONSTRAINT fk_orders_shippers
        FOREIGN KEY (shipper_id)
        REFERENCES shippers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    CONSTRAINT fk_order_details_orders
        FOREIGN KEY (order_id)
        REFERENCES orders(id),
    CONSTRAINT fk_order_details_products
        FOREIGN KEY (product_id)
        REFERENCES products(id)
);

