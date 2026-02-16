-- Transactions and Isolation Levels

-- 1. Basic Transaction (COMMIT)
BEGIN;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE id = 1;
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (3, 1, 1, 1500.00);
COMMIT;

-- 2. Basic Transaction (ROLLBACK) - Simulate an error
BEGIN;
UPDATE employees SET salary = salary * 1.10 WHERE department_id = 1;
-- Something goes wrong...
ROLLBACK;

-- 3. Savepoints: Partial rollback within a transaction
BEGIN;
INSERT INTO departments (name, location) VALUES ('R&D', 'Tokyo');
SAVEPOINT dept_added;
INSERT INTO employees (first_name, last_name, email, department_id, salary) 
VALUES ('Ghost', 'User', 'ghost@example.com', 99, 50000); -- This will fail due to FK
-- If failed, rollback to savepoint
ROLLBACK TO SAVEPOINT dept_added;
COMMIT;

-- 4. Isolation Levels (Demonstration of syntax)
-- Read Committed (Default in Postgres)
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;
SELECT SUM(salary) FROM employees;
COMMIT;

-- Repeatable Read
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
SELECT SUM(salary) FROM employees;
-- In this level, even if another transaction commits changes, 
-- this transaction sees the same data as when it started.
COMMIT;

-- Serializable
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;
-- Highest level, ensures transactions appear to run one after another.
COMMIT;
