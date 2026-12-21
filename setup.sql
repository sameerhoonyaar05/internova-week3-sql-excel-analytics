-- ============================================================
-- Internova Data Analyst Internship | Week 3 Assignment
-- File 1: Database setup (tables + sample data)
-- ============================================================
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS products;

CREATE TABLE departments (
    dept_id    INT PRIMARY KEY,
    dept_name  VARCHAR(50) NOT NULL,
    location   VARCHAR(50)
);

CREATE TABLE employees (
    emp_id     INT PRIMARY KEY,
    emp_name   VARCHAR(60) NOT NULL,
    dept_id    INT,
    job_title  VARCHAR(50),
    salary     INT,
    hire_date  DATE,
    city       VARCHAR(40),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE products (
    product_id    INT PRIMARY KEY,
    product_name  VARCHAR(60) NOT NULL,
    category      VARCHAR(40),
    price         INT
);

INSERT INTO departments VALUES
(1, 'IT',        'Bengaluru'),
(2, 'HR',        'Delhi'),
(3, 'Finance',   'Mumbai'),
(4, 'Sales',     'Delhi'),
(5, 'Marketing', 'Pune');

INSERT INTO employees VALUES
(1,  'Aarav Sharma',   1,    'Software Engineer', 75000,  '2020-03-15', 'Lucknow'),
(2,  'Priya Verma',    2,    'HR Executive',      48000,  '2019-07-01', 'Delhi'),
(3,  'Rohan Gupta',    3,    'Accountant',        55000,  '2021-01-10', 'Mumbai'),
(4,  'Sneha Singh',    1,    'Data Analyst',      68000,  '2021-06-20', 'Lucknow'),
(5,  'Vikram Yadav',   4,    'Sales Manager',     90000,  '2018-11-05', 'Delhi'),
(6,  'Anjali Mishra',  1,    'QA Engineer',       52000,  '2022-02-14', 'Pune'),
(7,  'Karan Malhotra', 4,    'Sales Executive',   45000,  '2022-08-30', 'Mumbai'),
(8,  'Neha Kapoor',    3,    'Financial Analyst', 72000,  '2020-09-12', 'Delhi'),
(9,  'Rahul Tiwari',   1,    'Senior Developer',  110000, '2017-04-25', 'Bengaluru'),
(10, 'Pooja Joshi',    2,    'HR Manager',        85000,  '2016-12-01', 'Lucknow'),
(11, 'Amit Pandey',    4,    'Sales Executive',   42000,  '2023-01-16', 'Lucknow'),
(12, 'Divya Nair',     1,    'Data Scientist',    98000,  '2019-05-22', 'Bengaluru'),
(13, 'Sanjay Rao',     3,    'Finance Manager',   105000, '2015-10-10', 'Mumbai'),
(14, 'Meera Iyer',     4,    'Sales Executive',   47000,  '2021-11-29', 'Pune'),
(15, 'Arjun Reddy',    1,    'Software Engineer', 71000,  '2022-07-18', 'Bengaluru'),
(16, 'Kavita Das',     2,    'Recruiter',         40000,  '2023-03-06', 'Delhi'),
(17, 'Manish Chauhan', NULL, 'Intern',            15000,  '2024-06-03', 'Lucknow'),
(18, 'Ritu Saxena',    3,    'Accountant',        50000,  '2022-04-11', 'Lucknow'),
(19, 'Deepak Bhatt',   4,    'Sales Executive',   44000,  '2023-09-25', 'Delhi'),
(20, 'Isha Agarwal',   1,    'Data Analyst',      62000,  '2023-02-08', 'Lucknow');

INSERT INTO products VALUES
(1,  'Laptop',       'Electronics', 55000),
(2,  'Smartphone',   'Electronics', 25000),
(3,  'Headphones',   'Electronics', 3000),
(4,  'Office Chair', 'Furniture',   7500),
(5,  'Study Table',  'Furniture',   9500),
(6,  'Notebook',     'Stationery',  60),
(7,  'Pen Pack',     'Stationery',  120),
(8,  'Backpack',     'Accessories', 1800),
(9,  'Water Bottle', 'Accessories', 450),
(10, 'Monitor',      'Electronics', 14000);
