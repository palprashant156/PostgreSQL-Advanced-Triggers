-- Triggers: Data Validation and Pre-processing

-- 1. Function to validate employee salary and update timestamp
CREATE OR REPLACE FUNCTION validate_employee_data()
RETURNS TRIGGER AS $$
BEGIN
    -- Validation: Salary must be positive
    IF NEW.salary <= 0 THEN
        RAISE EXCEPTION 'Salary must be greater than zero. Provided: %', NEW.salary;
    END IF;

    -- Pre-processing: Automatically update last_modified timestamp
    NEW.last_modified := CURRENT_TIMESTAMP;

    -- Pre-processing: Ensure email is lowercase
    NEW.email := LOWER(NEW.email);

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 2. Attach BEFORE trigger to employees table
CREATE TRIGGER trg_validate_employee
BEFORE INSERT OR UPDATE ON employees
FOR EACH ROW EXECUTE FUNCTION validate_employee_data();
