-- ============================================================
-- PROJECT 2: LIBRARY MANAGEMENT DATABASE SYSTEM
-- ============================================================
-- Database: library_database
-- Tables: books, users, transactions
-- Sample data: 10 books, 10 users, 3 transactions
-- ===========================================================
-- This one file includes:
-- 1. Database and table creation
-- 2. Sample INSERT records
-- 3. Book issue INSERT and UPDATE
-- 4. Book return UPDATE
-- 5. Issue, return, and JOIN verification queries
-- ============================================================

CREATE DATABASE IF NOT EXISTS library_database;
USE library_database;

-- 1. CREATE TABLES

CREATE TABLE IF NOT EXISTS books (
    book_id INT PRIMARY KEY,
    book_name VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    available_copies INT NOT NULL
);

CREATE TABLE IF NOT EXISTS users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS transactions (
    transaction_id INT PRIMARY KEY,
    book_id INT,
    user_id INT,
    issue_date DATE,
    return_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- 2. INSERT 10 SAMPLE BOOKS
INSERT IGNORE INTO books
    (book_id, book_name, author, available_copies)
VALUES
    (1, 'Java Programming', 'James Gosling', 4),
    (2, 'DBMS', 'Raghu Ramakrishnan', 3),
    (3, 'Python Basics', 'John Smith', 5),
    (4, 'HTML & CSS', 'Jon Duckett', 5),
    (5, 'JavaScript', 'David Flanagan', 4),
    (6, 'C Programming', 'Dennis Ritchie', 3),
    (7, 'Clean Code', 'Robert Martin', 4),
    (8, 'Web Design', 'Robin Williams', 2),
    (9, 'Data Structures', 'Mark Allen Weiss', 3),
    (10, 'Computer Networks', 'Andrew Tanenbaum', 4);

-- 3. INSERT 10 SAMPLE USERS
INSERT IGNORE INTO users
    (user_id, user_name, email)
VALUES
    (1, 'Raju', 'raju@example.com'),
    (2, 'Mani', 'mani@example.com'),
    (3, 'Prabha', 'prabha@example.com'),
    (4, 'Akash', 'akash@example.com'),
    (5, 'Prabhu', 'prabhu@example.com'),
    (6, 'Ramya', 'ramya@example.com'),
    (7, 'Athira', 'athira@example.com'),
    (8, 'Divya', 'divya@example.com'),
    (9, 'Mathy', 'mathy@example.com'),
    (10, 'Iniyan', 'iniyan@example.com');

-- 4. INSERT TWO SAMPLE TRANSACTIONS
-- Raju has Java Programming (currently Issued).
-- Mani borrowed DBMS and has returned it.
INSERT IGNORE INTO transactions
    (transaction_id, book_id, user_id, issue_date, return_date, status)
VALUES
    (1, 1, 1, '2026-12-28', NULL, 'Issued'),
    (2, 2, 2, '2026-12-20', '2026-12-25', 'Returned');

-- 5. VERIFY BASIC DATA
SELECT * FROM books ORDER BY book_id;
SELECT * FROM users ORDER BY user_id;
SELECT * FROM transactions ORDER BY transaction_id;

SELECT COUNT(*) AS total_books FROM books;
SELECT COUNT(*) AS total_users FROM users;

-- 6. BOOK ISSUE DEMONSTRATION
-- Prabha (user_id 3) borrows Python Basics (book_id 3).
-- The transaction is inserted only once.
INSERT IGNORE INTO transactions
    (transaction_id, book_id, user_id, issue_date, return_date, status)
VALUES
    (3, 3, 3, CURRENT_DATE(), NULL, 'Issued');

-- ROW_COUNT() is 1 only when transaction 3 was newly inserted.
-- Therefore the available count is reduced only once.
SET @new_issue_created = ROW_COUNT();

UPDATE books
SET available_copies = available_copies - 1
WHERE book_id = 3
  AND available_copies > 0
  AND @new_issue_created = 1;

-- 7. VERIFY CURRENTLY ISSUED BOOKS
-- This result includes the issued sample transactions.
SELECT
    t.transaction_id,
    u.user_name,
    b.book_name,
    t.issue_date,
    t.return_date,
    t.status,
    b.available_copies
FROM transactions AS t
JOIN users AS u ON t.user_id = u.user_id
JOIN books AS b ON t.book_id = b.book_id
WHERE t.status = 'Issued'
  AND t.return_date IS NULL
ORDER BY t.transaction_id;

-- 8. BOOK RETURN DEMONSTRATION
-- Return transaction 3 only if it is still Issued.
UPDATE transactions
SET return_date = CURRENT_DATE(),
    status = 'Returned'
WHERE transaction_id = 3
  AND status = 'Issued'
  AND return_date IS NULL;

-- ROW_COUNT() is 1 only when transaction 3 changed from Issued to Returned.
SET @return_was_updated = ROW_COUNT();

-- Increase the available count only when the return was just completed.
UPDATE books
SET available_copies = available_copies + 1
WHERE book_id = 3
  AND @return_was_updated = 1;

-- 9. VERIFY RETURNED BOOKS
SELECT
    t.transaction_id,
    u.user_name,
    b.book_name,
    t.issue_date,
    t.return_date,
    t.status,
    b.available_copies
FROM transactions AS t
JOIN users AS u ON t.user_id = u.user_id
JOIN books AS b ON t.book_id = b.book_id
WHERE t.status = 'Returned'
  AND t.return_date IS NOT NULL
ORDER BY t.transaction_id;

-- 10. COMPLETE TRANSACTION REPORT USING JOIN
SELECT
    u.user_name,
    b.book_name,
    t.issue_date,
    t.return_date,
    t.status
FROM transactions AS t
JOIN users AS u ON t.user_id = u.user_id
JOIN books AS b ON t.book_id = b.book_id
ORDER BY t.transaction_id;

-- 11. FINAL COUNTS AND BOOK AVAILABILITY
SELECT COUNT(*) AS total_transactions FROM transactions;
SELECT * FROM books ORDER BY book_id;

-- ============================================================
-- END OF PROJECT
-- ============================================================
