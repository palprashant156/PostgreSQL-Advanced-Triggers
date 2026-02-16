-- Triggers: BEFORE triggers for validation and auto-updates

-- 1. BEFORE UPDATE: Ensure salary doesn't decrease and update last_modified
CREATE OR REPLACE FUNCTION validate_employee_update()
RETURNS TRIGGER AS $$
BEGIN
    -- Update last_modified timestamp
    NEW.last_modified := CURRENT_TIMESTAMP;
    
    -- Business rule: Salary cannot be decreased
    IF NEW.salary < OLD.salary THEN
        RAISE EXCEPTION 'Salary decrease is not allowed: % -> %', OLD.salary, NEW.salary;
    END IF;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_before_employee_update
BEFORE UPDATE ON employees
FOR EACH ROW EXECUTE FUNCTION validate_employee_update();

-- 2. BEFORE INSERT: Validate email format (simple check)
CREATE OR REPLACE FUNCTION validate_email_format()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.email !~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$' THEN
        RAISE EXCEPTION 'Invalid email format: %', NEW.email;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_before_employee_insert
BEFORE INSERT ON employees
FOR EACH ROW EXECUTE FUNCTION validate_email_format();
