-- Internova Data Analyst Internship | Week 3 Assignment
-- File 2: All SQL queries (Task 1 to Task 5)
-- Run setup.sql first. Syntax is standard SQL (MySQL / SQLite / PostgreSQL compatible).

-- ============================================================
-- TASK 1
-- ============================================================

-- 1.1 Display all records
SELECT * FROM employees;

-- 1.2 Select specific columns
SELECT emp_name, job_title, salary
FROM employees;

-- 1.3 Column aliases
SELECT emp_name AS "Employee Name",
       job_title AS "Designation",
       salary AS "Monthly Salary",
       salary * 12 AS "Annual Salary"
FROM employees;

-- 1.4 Unique values with DISTINCT
SELECT DISTINCT city AS "Cities"
FROM employees;

-- ============================================================
-- TASK 2
-- ============================================================

-- 2.1 WHERE with comparison operator (>)
SELECT emp_name, job_title, salary
FROM employees
WHERE salary > 60000;

-- 2.2 WHERE with = and >= (AND)
SELECT emp_name, city, salary
FROM employees
WHERE city = 'Lucknow' AND salary >= 50000;

-- 2.3 WHERE with <>, BETWEEN and LIKE
SELECT emp_name, job_title, salary
FROM employees
WHERE salary BETWEEN 45000 AND 75000
  AND job_title <> 'Intern'
  AND job_title LIKE '%Analyst%';

-- 2.4 WHERE with < and date comparison
SELECT emp_name, hire_date, salary
FROM employees
WHERE hire_date < '2020-01-01' AND salary < 100000;

-- 2.5 ORDER BY (descending)
SELECT emp_name, salary
FROM employees
ORDER BY salary DESC;

-- 2.6 ORDER BY multiple columns
SELECT emp_name, dept_id, salary
FROM employees
ORDER BY dept_id ASC, salary DESC;

-- 2.7 Aggregate functions: COUNT, SUM, AVG, MIN, MAX
SELECT COUNT(*)            AS total_employees,
       SUM(salary)         AS total_salary,
       ROUND(AVG(salary),2) AS average_salary,
       MIN(salary)         AS lowest_salary,
       MAX(salary)         AS highest_salary
FROM employees;

-- 2.8 Aggregate functions with WHERE
SELECT COUNT(*) AS lucknow_employees,
       SUM(salary) AS lucknow_salary_total,
       ROUND(AVG(salary),2) AS lucknow_avg_salary
FROM employees
WHERE city = 'Lucknow';

-- ============================================================
-- TASK 3
-- ============================================================

-- 3.1 GROUP BY department
SELECT dept_id,
       COUNT(*)              AS employee_count,
       SUM(salary)           AS total_salary,
       ROUND(AVG(salary),2)  AS avg_salary,
       MAX(salary)           AS max_salary
FROM employees
GROUP BY dept_id;

-- 3.2 GROUP BY city
SELECT city,
       COUNT(*)             AS employee_count,
       ROUND(AVG(salary),2) AS avg_salary
FROM employees
GROUP BY city
ORDER BY employee_count DESC;

-- 3.3 HAVING with COUNT
SELECT dept_id, COUNT(*) AS employee_count
FROM employees
GROUP BY dept_id
HAVING COUNT(*) > 4;

-- 3.4 WHERE + GROUP BY + HAVING
SELECT dept_id,
       ROUND(AVG(salary),2) AS avg_salary
FROM employees
WHERE dept_id IS NOT NULL
GROUP BY dept_id
HAVING AVG(salary) > 60000
ORDER BY avg_salary DESC;

-- ============================================================
-- TASK 4
-- ============================================================

-- 4.1 INNER JOIN
SELECT e.emp_id, e.emp_name, e.job_title, d.dept_name, d.location
FROM employees e
INNER JOIN departments d
        ON e.dept_id = d.dept_id;

-- 4.2 LEFT JOIN
SELECT e.emp_id, e.emp_name, d.dept_name
FROM employees e
LEFT JOIN departments d
       ON e.dept_id = d.dept_id;

-- 4.3 RIGHT JOIN
SELECT d.dept_id, d.dept_name, e.emp_name
FROM employees e
RIGHT JOIN departments d
        ON e.dept_id = d.dept_id
ORDER BY d.dept_id;

-- 4.4 JOIN with GROUP BY (practical use)
SELECT d.dept_name,
       COUNT(e.emp_id)      AS employee_count,
       ROUND(AVG(e.salary),2) AS avg_salary
FROM departments d
LEFT JOIN employees e
       ON d.dept_id = e.dept_id
GROUP BY d.dept_name
ORDER BY employee_count DESC;

-- ============================================================
-- TASK 5
-- ============================================================

-- 5.1 Subquery: salary above average
SELECT emp_name, job_title, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)
ORDER BY salary DESC;

-- 5.2 Subquery: product price above average
SELECT product_name, category, price
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

-- 5.3 Subquery: highest paid employee
SELECT emp_name, job_title, salary
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

-- 5.4 Subquery with IN (multi-row)
SELECT emp_name, job_title
FROM employees
WHERE dept_id IN (SELECT dept_id
                  FROM departments
                  WHERE location = 'Delhi');
