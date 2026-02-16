-- Indexing Strategies and Performance Optimization

-- 1. B-Tree Index (Default): Useful for equality and range queries
-- Indexing frequently queried columns like email or last_name
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_last_name ON employees(last_name);

-- 2. Composite Index: Useful for queries filtering on multiple columns
-- Indexing department_id and salary together
CREATE INDEX idx_employees_dept_salary ON employees(department_id, salary);

-- 3. Expression/Functional Index: Useful for queries using functions in WHERE clause
-- Indexing lowercase emails for case-insensitive search
CREATE INDEX idx_employees_lower_email ON employees(LOWER(email));

-- 4. Partial Index: Useful for indexing a subset of data
-- Indexing only active or high-value orders
CREATE INDEX idx_orders_completed_high_value ON orders(id) 
WHERE status = 'Completed' AND total_amount > 1000;

-- 5. Performance Monitoring (EXPLAIN ANALYZE)
/*
-- Run this to see query plan and execution time
EXPLAIN ANALYZE
SELECT * FROM employees WHERE email = 'alice.smith@example.com';

EXPLAIN ANALYZE
SELECT * FROM employees WHERE department_id = 1 AND salary > 90000;
*/
