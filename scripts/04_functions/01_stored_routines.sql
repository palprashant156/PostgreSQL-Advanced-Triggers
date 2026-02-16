-- Stored Procedures and Functions (PL/pgSQL)

-- 1. Function to calculate annual bonus (returns a value)
CREATE OR REPLACE FUNCTION calculate_bonus(emp_id INT, percentage NUMERIC)
RETURNS NUMERIC AS $$
DECLARE
    current_salary NUMERIC;
    bonus NUMERIC;
BEGIN
    SELECT salary INTO current_salary FROM employees WHERE id = emp_id;
    
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Employee with ID % not found', emp_id;
    END IF;
    
    bonus := current_salary * (percentage / 100);
    RETURN bonus;
END;
$$ LANGUAGE plpgsql;

-- 2. Procedure to process a stock update (performs an action)
CREATE OR REPLACE PROCEDURE update_stock(prod_id INT, change_amount INT)
AS $$
BEGIN
    UPDATE products 
    SET stock_quantity = stock_quantity + change_amount 
    WHERE id = prod_id;
    
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Product with ID % not found', prod_id;
    END IF;
    
    COMMIT; -- Procedures can manage transactions
END;
$$ LANGUAGE plpgsql;

-- 3. Function with error handling (EXCEPTION)
CREATE OR REPLACE FUNCTION safe_divide(a NUMERIC, b NUMERIC)
RETURNS NUMERIC AS $$
BEGIN
    RETURN a / b;
EXCEPTION
    WHEN division_by_zero THEN
        RAISE NOTICE 'Caught division by zero error';
        RETURN 0;
END;
$$ LANGUAGE plpgsql;

-- Usage Examples:
-- SELECT calculate_bonus(1, 10);
-- CALL update_stock(1, -5);
-- SELECT safe_divide(10, 0);
