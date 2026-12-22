# Expense & Budget Tracker

A responsive web application built during my **QSpiders training internship** to track daily expenses in ₹ (INR), filter by category, and manage spending with browser `localStorage` persistence.

## Live Demo
- **Live Website:** [https://khushibembulge-ship-it.github.io/expense-tracker/](https://khushibembulge-ship-it.github.io/expense-tracker/)
- **Source Code:** [https://github.com/khushibembulge-ship-it/expense-tracker](https://github.com/khushibembulge-ship-it/expense-tracker)

## Features
- Add expenses with title, amount (₹), and category (`Food`, `Travel`, `Bills`, `Rent`, `Shopping`)
- Real-time total spending calculation
- Filter expenses by category
- Delete individual entries
- Input validation for empty fields or invalid amounts
- Data persists on page refresh using `localStorage`

## Tech Stack
- **Frontend:** HTML, CSS, JavaScript
- **Database Design:** MySQL (`database/schema.sql`, `database/queries.sql`)
- **Testing:** Manual Test Cases (`testing/test_cases.csv`)
- **Hosting:** GitHub Pages

## Project Structure
```text
expense-tracker/
├── index.html          # Main web application
├── database/
│   ├── schema.sql      # Normalized tables (categories & expenses)
│   └── queries.sql     # Analytical queries (JOIN, GROUP BY, subqueries)
├── testing/
│   └── test_cases.csv  # Positive & negative functional test cases
└── README.md
