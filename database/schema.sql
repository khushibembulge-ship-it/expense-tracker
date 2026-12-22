USE expense_tracker;

-- 1. View all expenses with their category names (INNER JOIN)
SELECT e.expense_id, e.title, c.category_name, e.amount, e.expense_date
FROM expenses e
INNER JOIN categories c ON e.category_id = c.category_id
ORDER BY e.expense_date DESC;

-- 2. Total amount spent per category (GROUP BY + SUM)
SELECT c.category_name, SUM(e.amount) AS total_spent
FROM expenses e
INNER JOIN categories c ON e.category_id = c.category_id
GROUP BY c.category_name
ORDER BY total_spent DESC;

-- 3. Categories where total spending is more than ₹500 (HAVING)
SELECT c.category_name, SUM(e.amount) AS total_spent
FROM expenses e
INNER JOIN categories c ON e.category_id = c.category_id
GROUP BY c.category_name
HAVING SUM(e.amount) > 500;

-- 4. Find expenses higher than the average expense (Subquery)
SELECT title, amount, expense_date
FROM expenses
WHERE amount > (SELECT AVG(amount) FROM expenses)
ORDER BY amount DESC;

-- 5. Count of transactions per category
SELECT c.category_name, COUNT(e.expense_id) AS expense_count
FROM categories c
LEFT JOIN expenses e ON c.category_id = e.category_id
GROUP BY c.category_name;
