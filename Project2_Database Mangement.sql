-- PROJECT 2 DATABASE SYSTEM) 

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

-- Ten books
INSERT IGNORE INTO books (book_id, book_name, author, available_copies)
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

-- Ten users
INSERT IGNORE INTO users (user_id, user_name, email)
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

-- One sample issue: Raju borrows Java Programming
INSERT IGNORE INTO transactions
(transaction_id, book_id, user_id, issue_date, return_date, status)
VALUES
(1, 1, 1, '2026-12-28', NULL, 'Issued');

-- View all books
SELECT * FROM books ORDER BY book_id;

-- View all users
SELECT * FROM users ORDER BY user_id;

-- View transactions
SELECT * FROM transactions;

-- JOIN: show user and borrowed book
SELECT
    users.user_name,
    books.book_name,
    transactions.issue_date,
    transactions.return_date,
    transactions.status
FROM transactions
JOIN users ON transactions.user_id = users.user_id
JOIN books ON transactions.book_id = books.book_id;

-- Count books and users
SELECT COUNT(*) AS total_books FROM books;
SELECT COUNT(*) AS total_users FROM users;

