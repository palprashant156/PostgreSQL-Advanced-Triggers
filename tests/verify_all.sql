-- Master Verification Script

-- 1. Verify Advanced Queries
\i scripts/01_advanced_queries/01_ctes.sql
\i scripts/01_advanced_queries/02_subqueries.sql
\i scripts/01_advanced_queries/03_window_functions.sql

-- 2. Verify Indexing (Syntax check)
\i scripts/02_indexing/01_indexing_strategies.sql

-- 3. Verify Functions
-- Test calculation function
SELECT id, first_name, calculate_bonus(id, 10) as bonus FROM employees;

-- 4. Verify Triggers
-- Test Validation Trigger (Should fail)
DO $$
BEGIN
    BEGIN
        INSERT INTO employees (first_name, last_name, email, department_id, salary)
        VALUES ('Bad', 'Salary', 'bad@example.com', 1, -100);
    EXCEPTION WHEN others THEN
        RAISE NOTICE 'Successfully caught bad salary: %', SQLERRM;
    END;
END $$;

-- Test Audit Trigger
INSERT INTO employees (first_name, last_name, email, department_id, salary)
VALUES ('Test', 'Audit', 'test.audit@example.com', 1, 50000);

SELECT * FROM audit_log ORDER BY changed_at DESC LIMIT 1;

-- Test Cascading Update Trigger
-- Initial order total
SELECT id, total_amount FROM orders WHERE id = 3;

-- Add an item
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES (3, 2, 2, 25.00);

-- Verify order total updated
SELECT id, total_amount FROM orders WHERE id = 3;

-- 5. Verify Transactions
\i scripts/03_transactions/01_transaction_control.sql
