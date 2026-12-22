CREATE DATABASE IF NOT EXISTS expense_tracker;
USE expense_tracker;

-- Normalized categories table
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

-- Expenses table linked to categories via foreign key
CREATE TABLE expenses (
    expense_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    amount DECIMAL(10, 2) NOT NULL CHECK (amount > 0),
    category_id INT NOT NULL,
    expense_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- Insert default categories
INSERT INTO categories (category_name) VALUES
('Food'),
('Travel'),
('Bills'),
('Rent'),
('Shopping');

-- Insert sample expenses (in INR)
INSERT INTO expenses (title, amount, category_id, expense_date) VALUES
('Lunch', 120.00, 1, '2026-12-01'),
('Auto to Class', 80.00, 2, '2026-12-01'),
('Wi-Fi Bill', 590.00, 3, '2026-12-02'),
('PG Rent', 6500.00, 4, '2026-12-03'),
('Notebook & Pen', 150.00, 5, '2026-12-04'),
('Dinner', 180.00, 1, '2026-12-05'),
('Metro Pass', 300.00, 2, '2026-12-06');
