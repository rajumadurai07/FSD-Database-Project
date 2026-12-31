-- PROJECT 2: LIBRARY MANAGEMENT DATABASE SYSTEM
-- Beginner-friendly MySQL project
-- Database: library_database

CREATE DATABASE IF NOT EXISTS library_database;
USE library_database;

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

-- SAMPLE DATA: 10 BOOKS
INSERT IGNORE INTO books (book_id, book_name, author, available_copies) VALUES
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

-- SAMPLE DATA: 10 USERS
INSERT IGNORE INTO users (user_id, user_name, email) VALUES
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

-- SAMPLE TRANSACTIONS
-- Raju has Java Programming (currently Issued).
-- Mani borrowed DBMS and returned it.
INSERT IGNORE INTO transactions
(transaction_id, book_id, user_id, issue_date, return_date, status) VALUES
(1, 1, 1, '2026-12-28', NULL, 'Issued'),
(2, 2, 2, '2026-12-20', '2026-12-25', 'Returned');

-- BASIC VERIFICATION
SELECT * FROM books ORDER BY book_id;
SELECT * FROM users ORDER BY user_id;
SELECT * FROM transactions ORDER BY transaction_id;
SELECT COUNT(*) AS total_books FROM books;
SELECT COUNT(*) AS total_users FROM users;

-- ISSUE VERIFICATION: expected Raju / Java Programming / Issued
SELECT t.transaction_id, u.user_name, b.book_name, t.issue_date, t.status
FROM transactions AS t
JOIN users AS u ON t.user_id = u.user_id
JOIN books AS b ON t.book_id = b.book_id
WHERE t.status = 'Issued' AND t.return_date IS NULL;

-- RETURN VERIFICATION: expected Mani / DBMS / Returned
SELECT t.transaction_id, u.user_name, b.book_name,
       t.issue_date, t.return_date, t.status
FROM transactions AS t
JOIN users AS u ON t.user_id = u.user_id
JOIN books AS b ON t.book_id = b.book_id
WHERE t.status = 'Returned' AND t.return_date IS NOT NULL;

-- COMPLETE TRANSACTION REPORT (JOIN)
SELECT u.user_name, b.book_name, t.issue_date,
       t.return_date, t.status
FROM transactions AS t
JOIN users AS u ON t.user_id = u.user_id
JOIN books AS b ON t.book_id = b.book_id
ORDER BY t.transaction_id;

-- OPTIONAL RETURN DEMONSTRATION:
-- Run ONLY if transaction 1 is still Issued.
-- First return one available copy, only while transaction 1 is Issued.
-- UPDATE books
-- SET available_copies = available_copies + 1
-- WHERE book_id = 1
--   AND EXISTS (
--       SELECT transaction_id
--       FROM (SELECT transaction_id, book_id, status FROM transactions) AS x
--       WHERE x.transaction_id = 1 AND x.book_id = 1 AND x.status = 'Issued'
--   );
--
-- Then mark transaction 1 as Returned.
-- UPDATE transactions
-- SET return_date = CURRENT_DATE(), status = 'Returned'
-- WHERE transaction_id = 1 AND status = 'Issued' AND return_date IS NULL;
--
-- Verify after return:
-- SELECT * FROM transactions WHERE transaction_id = 1;
-- SELECT * FROM books WHERE book_id = 1;
