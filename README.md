# SQL_practical_smart-library-management-system


AYUSH JIVANI


SQL

VIDEO LINK : https://github.com/ayushjivani082/SQL_practical_smart-library-management-system/tree/dba6a71da19399447ee5d5c0855339cf11eed367/SQL_smart%20library%20management%20system



## 1. Project Introduction

The Smart Library Management System is a database project created using MySQL.
It stores information about authors, books, library members, and book borrowing
transactions.

The project helps manage library records in an organized way. It uses SQL
queries to insert, display, update, and delete records. It also demonstrates
important SQL topics such as joins, subqueries, aggregate functions, date
functions, string functions, window functions, and CASE expressions.

## 2. Project Objectives

- Store author information.
- Store book information.
- Store library member information.
- Record book borrowing and returning details.
- Display available books.
- Find the most borrowed book.
- Calculate borrowing duration and estimated late days.
- Display information from related tables.
- Practice SQL commands and database concepts.

## 3. Software Requirements

| Requirement | Software |
|---|---|
| Database | MySQL |
| Query editor | MySQL Workbench or MySQL Command Line |
| SQL version | MySQL 8.0 or later |
| Project type | Database Management System |

## 4. Database Name

`smart_library`

The database contains four main tables:

1. `authors`
2. `books`
3. `members`
4. `transactions`

## 5. Database Tables

### 5.1 Authors Table

The authors table stores information about book authors.

| Column | Data type | Description |
|---|---|---|
| author_id | INT | Unique author ID; Primary Key |
| name | VARCHAR(100) | Author name |
| email | VARCHAR(100) | Author email |

### 5.2 Books Table

The books table stores information about books available in the library.

| Column | Data type | Description |
|---|---|---|
| book_id | INT | Unique book ID; Primary Key |
| title | VARCHAR(100) | Book title |
| author_id | INT | Author ID; Foreign Key |
| category | VARCHAR(50) | Book category |
| isbn | VARCHAR(20) | Book ISBN |
| published_date | DATE | Publication date |
| price | DECIMAL(10,2) | Book price |
| available_copies | INT | Available number of copies |

### 5.3 Members Table

The members table stores library member details.

| Column | Data type | Description |
|---|---|---|
| member_id | INT | Unique member ID; Primary Key |
| name | VARCHAR(100) | Member name |
| email | VARCHAR(100) | Member email |
| phone_number | VARCHAR(15) | Member phone number |
| membership_date | DATE | Membership registration date |
| membership_status | VARCHAR(20) | Added later using ALTER TABLE |

### 5.4 Transactions Table

The transactions table stores book borrowing and returning records.

| Column | Data type | Description |
|---|---|---|
| transaction_id | INT | Unique transaction ID; Primary Key |
| book_id | INT | Book ID; Foreign Key |
| member_id | INT | Member ID; Foreign Key |
| borrow_date | DATE | Date when the book was borrowed |
| return_date | DATE | Date when the book was returned; can be NULL |
| fine_amount | DECIMAL(10,2) | Fine amount recorded for the transaction |

## 6. ER Diagram

The following ER diagram shows the relationships between the four tables.

```mermaid
erDiagram
    AUTHORS ||--o{ BOOKS : writes
    BOOKS ||--o{ TRANSACTIONS : appears_in
    MEMBERS ||--o{ TRANSACTIONS : makes

    AUTHORS {
        INT author_id PK
        VARCHAR name
        VARCHAR email
    }

    BOOKS {
        INT book_id PK
        VARCHAR title
        INT author_id FK
        VARCHAR category
        VARCHAR isbn
        DATE published_date
        DECIMAL price
        INT available_copies
    }

    MEMBERS {
        INT member_id PK
        VARCHAR name
        VARCHAR email
        VARCHAR phone_number
        DATE membership_date
        VARCHAR membership_status
    }

    TRANSACTIONS {
        INT transaction_id PK
        INT book_id FK
        INT member_id FK
        DATE borrow_date
        DATE return_date
        DECIMAL fine_amount
    }
```

### ER Diagram Explanation

- One author can be associated with many books.
- Each book refers to an author through `author_id`.
- One book can appear in many transaction records over time.
- Each transaction refers to one book through `book_id`.
- One member can have many transaction records.
- Each transaction refers to one member through `member_id`.

### Relationship Summary

| Relationship | Type | Connection |
|---|---|---|
| Authors to Books | One-to-Many | authors.author_id = books.author_id |
| Books to Transactions | One-to-Many | books.book_id = transactions.book_id |
| Members to Transactions | One-to-Many | members.member_id = transactions.member_id |

## 7. Keys Used in the Project

### Primary Key

A Primary Key uniquely identifies each row in a table.

Primary Keys used:

- `authors.author_id`
- `books.book_id`
- `members.member_id`
- `transactions.transaction_id`

### Foreign Key

A Foreign Key connects one table to another table.

Foreign Keys used:

- `books.author_id` references `authors.author_id`.
- `transactions.book_id` references `books.book_id`.
- `transactions.member_id` references `members.member_id`.

## 8. SQL Requirements Covered

This project demonstrates the following SQL topics:

1. CRUD Operations
2. WHERE, HAVING, and LIMIT
3. AND, OR, and NOT Operators
4. Sorting and Grouping
5. Aggregate Functions
6. Primary Key and Foreign Key
7. Joins
8. Subqueries
9. Date and Time Functions
10. String Functions
11. Window Functions
12. CASE Expressions

## 9. Explanation of SQL Operations

### 9.1 CREATE DATABASE

```sql
CREATE DATABASE smart_library;
USE smart_library;
```

`CREATE DATABASE` creates a new database.
`USE` selects the database for the following SQL commands.

### 9.2 CREATE TABLE

`CREATE TABLE` creates a table and defines its columns and data types.
Primary Key and Foreign Key constraints are also defined while creating tables.

### 9.3 INSERT

`INSERT INTO` adds new records to a table.
The project uses INSERT statements to add authors, books, members, and
transactions.

### 9.4 CRUD Operations

CRUD stands for:

- Create: add a new record using INSERT.
- Read: display records using SELECT.
- Update: change existing records using UPDATE.
- Delete: remove records using DELETE.

The project demonstrates adding author, book, and member records, updating
book availability, recording a return date, and deleting members who have no
borrowing record within the specified period.

### 9.5 WHERE, HAVING, and LIMIT

- WHERE filters individual rows before grouping.
- HAVING filters grouped results.
- LIMIT restricts the number of rows returned.

The project uses these clauses to find recently published books, expensive
books, older memberships, and categories containing more than one book.

### 9.6 AND, OR, and NOT

- AND requires both conditions to be true.
- OR requires at least one condition to be true.
- NOT reverses a condition.

These operators are used to filter books and members.

### 9.7 Sorting and Grouping

`ORDER BY` sorts records in ascending or descending order.
`GROUP BY` combines rows that have the same value in selected columns.

The project sorts book titles and groups books by category. It also counts
the number of transactions for each member.

### 9.8 Aggregate Functions

Aggregate functions calculate a result from multiple rows.

| Function | Purpose |
|---|---|
| COUNT() | Counts rows |
| AVG() | Calculates average |
| SUM() | Calculates total |
| MAX() | Finds maximum value |
| MIN() | Finds minimum value |

The project calculates category-wise book counts, average book price, total
fines, highest price, lowest price, and the most borrowed book.

### 9.9 Primary Key and Foreign Key

Primary Keys identify records uniquely. Foreign Keys maintain relationships
between related tables and help maintain referential integrity.

The project uses these keys to connect authors with books, and books and
members with transactions.

### 9.10 Joins

Joins retrieve related information from multiple tables.

| Join | Purpose |
|---|---|
| INNER JOIN | Returns matching rows from both tables |
| LEFT JOIN | Returns all rows from the left table and matching rows from the right |
| RIGHT JOIN | Returns all rows from the right table and matching rows from the left |
| FULL OUTER JOIN | Returns rows from both sides, including unmatched rows |

MySQL does not directly support FULL OUTER JOIN. The project demonstrates
the equivalent result using `UNION` with LEFT JOIN and RIGHT JOIN.

### 9.11 Subqueries

A subquery is a query written inside another SQL query.

The project uses subqueries to:

- Find books borrowed by members registered after a given date.
- Find the most borrowed book.
- Find members who have never borrowed a book.

### 9.12 Date and Time Functions

| Function | Purpose |
|---|---|
| YEAR() | Extracts the year from a date |
| DATEDIFF() | Finds the number of days between dates |
| DATE_FORMAT() | Displays a date in a chosen format |
| DATE_SUB() | Subtracts an interval from a date |
| CURDATE() | Returns the current date |
| GREATEST() | Returns the greatest supplied value |

The project groups books by publication year, calculates borrowing duration,
formats borrowing dates, and displays estimated late days and fines.

The late-fine example assumes a 14-day borrowing period and ₹10 for each
additional day. This is an example calculation, not a stored library policy.

### 9.13 String Functions

| Function | Purpose |
|---|---|
| UPPER() | Converts text to uppercase |
| TRIM() | Removes leading and trailing spaces |

The project displays book titles in uppercase, trims author names, and
replaces missing email values with `Not Provided`.

### 9.14 Window Functions

Window functions calculate values across related rows without combining
those rows into one grouped result.

The project demonstrates:

- `RANK()` to rank books by borrowing count.
- `COUNT() OVER()` to calculate cumulative borrowing counts for members.
- `AVG() OVER()` to calculate a moving average of monthly transactions.

### 9.15 CASE Expressions

`CASE` checks conditions and returns a value based on the first matching
condition.

The project uses CASE to set member status as Active or Inactive and to
classify books as New Arrival, Classic, or Regular.

## 10. Important Queries and Their Purpose

| Query | Purpose |
|---|---|
| SELECT * FROM books | Displays all books |
| SELECT * FROM members | Displays all members |
| ORDER BY price DESC | Shows expensive books first |
| GROUP BY category | Groups books by category |
| AVG(price) | Calculates average price |
| SUM(fine_amount) | Calculates total recorded fines |
| INNER JOIN | Displays book and author details |
| LEFT JOIN | Displays members and their transactions |
| DATEDIFF() | Calculates borrowing duration |
| RANK() | Ranks books by borrowing count |
| CASE | Creates status labels |

## 11. Project Workflow

1. Create the `smart_library` database.
2. Select the database.
3. Create the four tables.
4. Insert authors, books, and members.
5. Insert transaction records.
6. Perform CRUD operations.
7. Execute filtering and sorting queries.
8. Execute aggregate functions.
9. Check primary and foreign key relationships.
10. Execute JOIN queries.
11. Execute subqueries.
12. Execute date and string functions.
13. Execute window functions.
14. Execute CASE expressions.
15. Display the final table records.
16. Run the deletion operation at the end.

## 12. Important Execution Notes

- Run the SQL script in order, from top to bottom.
- Use a fresh database for the first full execution.
- If the database and tables already exist, do not run CREATE statements again
  without preparing a fresh database.
- The project uses window functions and CTEs, so MySQL 8.0 or later is needed.
- Run the deletion section only after checking which members will be deleted.
- The deletion operation removes transaction records for members who have
  no borrowing record within the last year, then removes those members.
- The final record counts depend on the data and the date when the script runs.
- `return_date` can be NULL for a book that has not yet been returned.

## 13. Expected Project Output

After running the script, the database contains:

- An authors table with author records.
- A books table with book details and available copies.
- A members table with member details and membership status.
- A transactions table with borrowing and returning details.

The SELECT queries display information such as available books, books by
category, member borrowing counts, book rankings, and transaction dates.

The exact final rows may change after UPDATE and DELETE statements are run.

## 14. Conclusion

The Smart Library Management System demonstrates how MySQL can be used to
store and manage library information. It connects authors, books, members,
and transactions through primary and foreign keys.

This project provides practical experience with database creation, table
relationships, data manipulation, filtering, joins, subqueries, aggregate
functions, date functions, string functions, window functions, and CASE
expressions.

It is a beginner-friendly SQL project for understanding how a relational
database works in a library management system.
