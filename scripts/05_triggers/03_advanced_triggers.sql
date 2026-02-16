-- Triggers: INSTEAD OF and Cascading Updates

-- 1. INSTEAD OF Trigger (for Views)
-- Create a view for department summaries
CREATE OR REPLACE VIEW department_summary AS
SELECT d.id, d.name, COUNT(e.id) as emp_count, SUM(e.salary) as total_payroll
FROM departments d
LEFT JOIN employees e ON d.id = e.department_id
GROUP BY d.id, d.name;

-- INSTEAD OF Trigger to allow "inserts" into this view by redirecting to departments table
CREATE OR REPLACE FUNCTION handle_dept_summary_insert()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO departments (name) VALUES (NEW.name);
    RETURN NULL; -- In INSTEAD OF triggers, returning NULL is fine if handled
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_instead_of_dept_summary
INSTEAD OF INSERT ON department_summary
FOR EACH ROW EXECUTE FUNCTION handle_dept_summary_insert();

-- 2. AFTER Trigger for Cascading Updates (Business Logic)
-- Automatically update order total_amount when order_items are changed
CREATE OR REPLACE FUNCTION update_order_total()
RETURNS TRIGGER AS $$
BEGIN
    IF (TG_OP = 'INSERT' OR TG_OP = 'UPDATE') THEN
        UPDATE orders 
        SET total_amount = (SELECT SUM(quantity * unit_price) FROM order_items WHERE order_id = NEW.order_id)
        WHERE id = NEW.order_id;
        RETURN NEW;
    ELSIF (TG_OP = 'DELETE') THEN
        UPDATE orders 
        SET total_amount = (SELECT COALESCE(SUM(quantity * unit_price), 0) FROM order_items WHERE order_id = OLD.order_id)
        WHERE id = OLD.order_id;
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_cascade_order_total
AFTER INSERT OR UPDATE OR DELETE ON order_items
FOR EACH ROW EXECUTE FUNCTION update_order_total();
