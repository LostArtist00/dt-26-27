
CREATE SCHEMA IF NOT EXISTS bronze;

DROP TABLE IF EXISTS bronze.orderdetails;
DROP TABLE IF EXISTS bronze.orders;
DROP TABLE IF EXISTS bronze.products;
DROP TABLE IF EXISTS bronze.categories;
DROP TABLE IF EXISTS bronze.customers;
DROP TABLE IF EXISTS bronze.employees;
DROP TABLE IF EXISTS bronze.shippers;
DROP TABLE IF EXISTS bronze.suppliers;

CREATE TABLE bronze.categories (
    categoryid TEXT,
    categoryname TEXT,
    description TEXT
);

CREATE TABLE bronze.customers (
    customerid TEXT,
    customername TEXT,
    contactname TEXT,
    address TEXT,
    city TEXT,
    postalcode TEXT,
    country TEXT
);

CREATE TABLE bronze.employees (
    employeeid TEXT,
    lastname TEXT,
    firstname TEXT,
    birthdate TEXT,
    photo TEXT,
    notes TEXT
);

CREATE TABLE bronze.orderdetails (
    orderdetailid TEXT,
    orderid TEXT,
    productid TEXT,
    quantity TEXT
);

CREATE TABLE bronze.orders (
    orderid TEXT,
    customerid TEXT,
    employeeid TEXT,
    orderdate TEXT,
    shipperid TEXT
);

CREATE TABLE bronze.products (
    productid TEXT,
    productname TEXT,
    supplierid TEXT,
    categoryid TEXT,
    unit TEXT,
    price TEXT
);

CREATE TABLE bronze.shippers (
    shipperid TEXT,
    shippername TEXT,
    phone TEXT
);

CREATE TABLE bronze.suppliers (
    supplierid TEXT,
    suppliername TEXT,
    contactname TEXT,
    address TEXT,
    city TEXT,
    postalcode TEXT,
    country TEXT,
    phone TEXT
);

\copy bronze.categories FROM 'data/categories.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.customers FROM 'data/customers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.employees FROM 'data/employees.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.orderdetails FROM 'data/orderdetails.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.orders FROM 'data/orders.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.products FROM 'data/products.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.shippers FROM 'data/shippers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
\copy bronze.suppliers FROM 'data/suppliers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ';', ENCODING 'UTF8');
