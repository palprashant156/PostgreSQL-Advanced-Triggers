-- Common Table Expressions (CTEs) examples

-- 1. Simple CTE for department stats
WITH DeptStats AS (
    SELECT 
        d.name as department_name,
        COUNT(e.id) as employee_count,
        AVG(e.salary) as avg_salary
    FROM departments d
    LEFT JOIN employees e ON d.id = e.department_id
    GROUP BY d.name
)
SELECT * FROM DeptStats WHERE employee_count > 0;

-- 2. Recursive CTE for organizational hierarchy (mocking parent_id)
-- Note: Requires adding parent_id to employees table for real use
-- This is a placeholder for the concept
/*
WITH RECURSIVE Hierarchy AS (
    SELECT id, first_name, last_name, manager_id, 1 as level
    FROM employees
    WHERE manager_id IS NULL
    UNION ALL
    SELECT e.id, e.first_name, e.last_name, e.manager_id, h.level + 1
    FROM employees e
    INNER JOIN Hierarchy h ON e.manager_id = h.id
)
SELECT * FROM Hierarchy;
*/