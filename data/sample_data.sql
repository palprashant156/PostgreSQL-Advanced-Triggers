-- Sample Data for PostgreSQL Advanced & Triggers

-- Insert Departments
INSERT INTO departments (name, location) VALUES
('Engineering', 'San Francisco'),
('Sales', 'New York'),
('Marketing', 'London'),
('HR', 'Berlin');

-- Insert Employees
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES
('Alice', 'Smith', 'alice.smith@example.com', 1, 95000, '2022-01-15'),
('Bob', 'Johnson', 'bob.johnson@example.com', 1, 105000, '2021-03-22'),
('Charlie', 'Brown', 'charlie.brown@example.com', 2, 75000, '2023-05-10'),
('David', 'Wilson', 'david.wilson@example.com', 2, 80000, '2022-11-01'),
('Eva', 'Davis', 'eva.davis@example.com', 3, 70000, '2023-08-15'),
('Frank', 'Miller', 'frank.miller@example.com', 4, 65000, '2024-02-01');

-- Insert Products
INSERT INTO products (name, description, price, stock_quantity, category) VALUES
('Laptop Pro', 'High-end laptop', 1500.00, 50, 'Electronics'),
('Wireless Mouse', 'Ergonomic mouse', 25.00, 200, 'Accessories'),
('Mechanical Keyboard', 'RGB lighting keyboard', 100.00, 100, 'Accessories'),
('Monitor 4K', '32-inch 4K monitor', 400.00, 30, 'Electronics');

-- Insert Orders
INSERT INTO orders (employee_id, order_date, status, total_amount) VALUES
(3, '2025-01-01 10:00:00', 'Completed', 1550.00),
(4, '2025-01-05 14:30:00', 'Completed', 125.00),
(3, '2025-01-07 09:15:00', 'Pending', 400.00);

-- Insert Order Items
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 1500.00),
(1, 2, 2, 25.00),
(2, 2, 1, 25.00),
(2, 3, 1, 100.00),
(3, 4, 1, 400.00);
