-- Subqueries examples

-- 1. Scalar Subquery: Find employees with the maximum salary
SELECT first_name, last_name, salary
FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

-- 2. Correlated Subquery: Find departments that have at least one employee with salary > 90000
SELECT d.name
FROM departments d
WHERE EXISTS (
    SELECT 1 
    FROM employees e 
    WHERE e.department_id = d.id AND e.salary > 90000
);

-- 3. Subquery in FROM clause (Inline View): Get total sales per employee
SELECT e.first_name, e.last_name, order_summary.total_sales
FROM employees e
JOIN (
    SELECT employee_id, SUM(total_amount) as total_sales
    FROM orders
    GROUP BY employee_id
) order_summary ON e.id = order_summary.employee_id;
