-- Window Functions examples

-- 1. RANK() and DENSE_RANK(): Rank employees by salary within their department
SELECT 
    first_name, 
    last_name, 
    salary, 
    department_id,
    RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) as salary_rank,
    DENSE_RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) as salary_dense_rank
FROM employees;

-- 2. ROW_NUMBER(): Get the most recent order for each employee
SELECT * FROM (
    SELECT 
        o.id as order_id, 
        o.employee_id, 
        o.order_date,
        ROW_NUMBER() OVER (PARTITION BY o.employee_id ORDER BY o.order_date DESC) as rn
    FROM orders o
) t WHERE rn = 1;

-- 3. SUM() OVER(): Running total of sales
SELECT 
    id, 
    order_date, 
    total_amount,
    SUM(total_amount) OVER (ORDER BY order_date) as running_total
FROM orders;

-- 4. LAG() and LEAD(): Compare salary with the next/previous employee in the same department
SELECT 
    first_name, 
    salary, 
    department_id,
    LAG(salary) OVER (PARTITION BY department_id ORDER BY salary) as prev_salary,
    LEAD(salary) OVER (PARTITION BY department_id ORDER BY salary) as next_salary
FROM employees;