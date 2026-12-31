# Library Management Database System – Project 2

A beginner-level relational database project built with MySQL and MySQL Workbench.

## Project overview
This project manages library books, users, and book issue/return transactions. It demonstrates table relationships, sample data, SQL queries, and JOIN operations.

## Requirements
- MySQL Server 8.0 or later
- MySQL Workbench 8.0 or later

## Files
- `Library_Management_Database_Project.sql` – database schema, sample records, and verification queries
- `README.md` – setup and project documentation
- `.gitignore` – ignores temporary, editor, OS, and local secret files

## Database structure

| Table | Purpose | Key |
|---|---|---|
| `books` | Book name, author, available copies | `book_id` primary key |
| `users` | User name and email | `user_id` primary key |
| `transactions` | Issue and return records | `transaction_id` primary key |

`transactions.book_id` references `books.book_id`.  
`transactions.user_id` references `users.user_id`.

## Sample data
- 10 books: Java Programming, DBMS, Python Basics, HTML & CSS, JavaScript, C Programming, Clean Code, Web Design, Data Structures, Computer Networks.
- 10 users: Raju, Mani, Prabha, Akash, Prabhu, Ramya, Athira, Divya, Mathy, Iniyan.
- 2 transactions: Raju has Java Programming (Issued); Mani borrowed DBMS (Returned).

## Run the project
1. Start MySQL Server and open MySQL Workbench.
2. Connect to your local MySQL server.
3. Select **File → Open SQL Script**.
4. Open `Library_Management_Database_Project.sql`.
5. Execute the script using the lightning **Run** button.
6. Refresh **SCHEMAS** and expand `library_database` → `Tables`.
7. Confirm the `books`, `users`, and `transactions` tables exist.

## Expected verification results
After a fresh run:
- `total_books` = 10
- `total_users` = 10
- Sample transactions = 2
- Issue verification returns Raju / Java Programming / Issued.
- Return verification returns Mani / DBMS / Returned.

The SQL script includes queries for all books, all users, all transactions, counts, issue verification, return verification, and a combined JOIN report.

## Issue and return demonstration
The sample data already includes one Issued transaction and one Returned transaction. Use the verification queries to see both states.

An optional commented return demonstration is included at the bottom of the SQL file. Uncomment and run it only if transaction 1 is still Issued. It increases the available copy count once and changes the transaction status to Returned. Do not repeatedly run the optional return statements.

## Running from a clean database
The script uses `CREATE DATABASE IF NOT EXISTS` and `INSERT IGNORE`. These prevent common duplicate-creation and duplicate-primary-key errors, but they do not reset existing records.

To start over, back up any important data and run this separately:

```sql
DROP DATABASE IF EXISTS library_database;
```

This permanently deletes the existing `library_database` and all its tables/data. Then execute the project SQL script again.

## SQL concepts covered
`CREATE DATABASE`, `CREATE TABLE`, `INSERT IGNORE`, `SELECT`, `COUNT`, `UPDATE`, `PRIMARY KEY`, `FOREIGN KEY`, `JOIN`, `WHERE`, and `ORDER BY`.

## Conclusion
This project demonstrates a simple relational database for managing books, users, and issue/return transactions using beginner-level MySQL concepts.
