CREATE DATABASE smart_library;
USE smart_library;

-- 1. CREATE TABLES

CREATE TABLE authors (
    author_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    author_id INT,
    category VARCHAR(50),
    isbn VARCHAR(20),
    published_date DATE,
    price DECIMAL(10,2),
    available_copies INT,
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

CREATE TABLE members (
    member_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone_number VARCHAR(15),
    membership_date DATE
);

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    book_id INT,
    member_id INT,
    borrow_date DATE,
    return_date DATE,
    fine_amount DECIMAL(10,2),
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);


-- 2. INSERT DATA

INSERT INTO authors VALUES
(1,'Ramesh Sharma','ramesh@gmail.com'),
(2,'Priya Patel','priya@gmail.com'),
(3,'Amit Verma','amit@gmail.com'),
(4,'Neha Shah','neha@gmail.com'),
(5,'Rahul Mehta','rahul@gmail.com'),
(6,'Kavita Rao','kavita@gmail.com'),
(7,'Suresh Joshi','suresh@gmail.com'),
(8,'Vikram Singh','vikram@gmail.com');

INSERT INTO books VALUES
(1,'Python Basics',1,'Science','ISBN101','2021-05-10',450,5),
(2,'Data Science',2,'Science','ISBN102','2023-06-15',650,3),
(3,'Indian History',3,'History','ISBN103','1998-04-12',350,6),
(4,'MySQL Guide',4,'Technology','ISBN104','2022-08-20',550,4),
(5,'Rich Dad Poor Dad',5,'Finance','ISBN105','1997-09-01',400,2),
(6,'Machine Learning',6,'Technology','ISBN106','2024-02-18',750,5),
(7,'Computer Basics',7,'Education','ISBN107','2019-11-25',300,3),
(8,'SQL Learning',8,'Technology','ISBN108','2025-01-10',500,4);

INSERT INTO members VALUES
(1,'Rahul Sharma','rahul@gmail.com','9876543210','2023-01-10'),
(2,'Priya Patel','priya@gmail.com','9876543211','2024-05-20'),
(3,'Amit Verma','amit@gmail.com','9876543212','2025-02-15'),
(4,'Neha Shah','neha@gmail.com','9876543213','2022-11-05'),
(5,'Rohan Mehta','rohan@gmail.com','9876543214','2026-03-01'),
(6,'Sneha Joshi',NULL,'9876543215','2021-08-18'),
(7,'Karan Desai','karan@gmail.com','9876543216','2024-01-12'),
(8,'Anjali Gupta','anjali@gmail.com','9876543217','2026-05-10');

INSERT INTO transactions VALUES
(1,1,1,'2026-08-10','2026-08-20',0),
(2,2,2,'2026-09-05','2026-09-25',20),
(3,1,3,'2026-10-02','2026-10-12',0),
(4,4,4,'2026-10-15','2026-11-01',10),
(5,3,5,'2026-11-02','2026-11-18',0),
(6,2,1,'2026-11-20','2026-12-01',0),
(7,5,6,'2026-12-02',NULL,0),
(8,4,1,'2026-06-10','2026-06-20',0),
(9,6,1,'2026-07-10','2026-07-22',0),
(10,7,1,'2026-08-10','2026-08-20',0);


-- 3. CRUD OPERATIONS

INSERT INTO authors VALUES
(9,'Vikram Singh','vikram@gmail.com');

INSERT INTO books VALUES
(9,'SQL Learning',9,'Technology','ISBN109','2025-01-10',500,4);

INSERT INTO members VALUES
(9,'Anjali Gupta','anjali@gmail.com','9876543218','2026-05-10');


INSERT INTO transactions VALUES
(11,7,7,'2026-12-05',NULL,0);

UPDATE books
SET available_copies = available_copies - 1
WHERE book_id = 7;

-- Return a book

UPDATE transactions
SET return_date = '2026-12-10'
WHERE transaction_id = 11;

UPDATE books
SET available_copies = available_copies + 1
WHERE book_id = 7;

SELECT *
FROM books
WHERE available_copies > 0;


-- 4. WHERE, HAVING, LIMIT

SELECT *
FROM books
WHERE published_date > '2015-12-31';

SELECT *
FROM books
ORDER BY price DESC
LIMIT 5;

SELECT *
FROM members
WHERE membership_date < '2022-01-01';

SELECT category, COUNT(*) AS total_books
FROM books
GROUP BY category
HAVING COUNT(*) > 1;


-- 5. AND, OR, NOT OPERATORS

SELECT *
FROM books
WHERE category = 'Science' AND price < 500;

SELECT *
FROM books
WHERE NOT available_copies > 0;

SELECT *
FROM members
WHERE membership_date > '2020-12-31'
OR member_id IN (
    SELECT member_id
    FROM transactions
    GROUP BY member_id
    HAVING COUNT(*) > 3
);

-- 6. SORTING AND GROUPING

SELECT *
FROM books
ORDER BY title ASC;

SELECT members.member_id, members.name,
COUNT(transactions.transaction_id) AS total_borrowed
FROM members
LEFT JOIN transactions
ON members.member_id = transactions.member_id
GROUP BY members.member_id, members.name;

SELECT category, COUNT(*) AS total_books
FROM books
GROUP BY category;


-- 7. AGGREGATE FUNCTIONS

SELECT category, COUNT(*) AS total_books
FROM books
GROUP BY category;

SELECT AVG(price) AS average_price
FROM books;

SELECT books.book_id, books.title,
COUNT(transactions.transaction_id) AS total_borrowed
FROM books
JOIN transactions
ON books.book_id = transactions.book_id
GROUP BY books.book_id, books.title
ORDER BY total_borrowed DESC
LIMIT 1;

SELECT SUM(fine_amount) AS total_fines
FROM transactions;

SELECT MAX(price) AS highest_price,
MIN(price) AS lowest_price
FROM books;


-- 8. PRIMARY AND FOREIGN KEYS

SELECT *
FROM books
WHERE author_id IN (
    SELECT author_id
    FROM authors
);

SELECT *
FROM transactions
WHERE member_id IN (
    SELECT member_id
    FROM members
);

SHOW CREATE TABLE books;
SHOW CREATE TABLE transactions;


-- 9. JOINS

-- INNER JOIN

SELECT books.title, authors.name AS author_name
FROM books
INNER JOIN authors
ON books.author_id = authors.author_id;

-- LEFT JOIN

SELECT members.name, transactions.book_id,
transactions.borrow_date
FROM members
LEFT JOIN transactions
ON members.member_id = transactions.member_id;

-- RIGHT JOIN

SELECT books.title
FROM transactions
RIGHT JOIN books
ON transactions.book_id = books.book_id
WHERE transactions.transaction_id IS NULL;

-- FULL OUTER JOIN using UNION

SELECT members.member_id, members.name
FROM members
LEFT JOIN transactions
ON members.member_id = transactions.member_id
WHERE transactions.transaction_id IS NULL

UNION

SELECT members.member_id, members.name
FROM members
RIGHT JOIN transactions
ON members.member_id = transactions.member_id
WHERE members.member_id IS NULL;


-- 10. SUBQUERIES

SELECT *
FROM books
WHERE book_id IN (
    SELECT book_id
    FROM transactions
    WHERE member_id IN (
        SELECT member_id
        FROM members
        WHERE membership_date > '2022-12-31'
    )
);

SELECT *
FROM books
WHERE book_id = (
    SELECT book_id
    FROM transactions
    GROUP BY book_id
    ORDER BY COUNT(*) DESC
    LIMIT 1
);

SELECT *
FROM members
WHERE member_id NOT IN (
    SELECT member_id
    FROM transactions
);


-- 11. DATE AND TIME FUNCTIONS

SELECT YEAR(published_date) AS publish_year,
COUNT(*) AS total_books
FROM books
GROUP BY YEAR(published_date);

SELECT transaction_id, borrow_date, return_date,
DATEDIFF(return_date, borrow_date) AS total_days
FROM transactions
WHERE return_date IS NOT NULL;

SELECT transaction_id,
borrow_date,
return_date,
GREATEST(DATEDIFF(return_date, borrow_date) - 14, 0)
AS late_days,
GREATEST(DATEDIFF(return_date, borrow_date) - 14, 0) * 10
AS calculated_fine
FROM transactions
WHERE return_date IS NOT NULL;

SELECT transaction_id,
DATE_FORMAT(borrow_date,'%d-%m-%Y') AS borrow_date
FROM transactions;


-- 12. STRING FUNCTIONS

SELECT UPPER(title) AS book_title
FROM books;

UPDATE authors
SET name = TRIM(name);

SELECT name
FROM authors;

UPDATE authors
SET email = 'Not Provided'
WHERE email IS NULL;

UPDATE members
SET email = 'Not Provided'
WHERE email IS NULL;


-- 13. WINDOW FUNCTIONS

SELECT books.title,
COUNT(transactions.transaction_id) AS total_borrowed,
RANK() OVER (
    ORDER BY COUNT(transactions.transaction_id) DESC
) AS book_rank
FROM books
LEFT JOIN transactions
ON books.book_id = transactions.book_id
GROUP BY books.book_id, books.title;

SELECT member_id, borrow_date,
COUNT(*) OVER (
    PARTITION BY member_id
    ORDER BY borrow_date
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
) AS cumulative_books
FROM transactions;

WITH monthly_books AS (
    SELECT
    DATE_FORMAT(borrow_date,'%Y-%m') AS month,
    COUNT(*) AS total_books
    FROM transactions
    GROUP BY DATE_FORMAT(borrow_date,'%Y-%m')
)
SELECT month, total_books,
AVG(total_books) OVER (
    ORDER BY month
    ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
) AS moving_average
FROM monthly_books;


ALTER TABLE members
ADD membership_status VARCHAR(20);

UPDATE members
SET membership_status =
CASE
    WHEN member_id IN (
        SELECT member_id
        FROM transactions
        WHERE borrow_date >= DATE_SUB(
            CURDATE(), INTERVAL 6 MONTH
        )
    )
    THEN 'Active'
    ELSE 'Inactive'
END;

SELECT title, published_date,
CASE
    WHEN YEAR(published_date) > 2020
        THEN 'New Arrival'
    WHEN YEAR(published_date) < 2000
        THEN 'Classic'
    ELSE 'Regular'
END AS book_status
FROM books;

SELECT * FROM authors;
SELECT * FROM books;
SELECT * FROM members;
SELECT * FROM transactions;

SHOW TABLES;


DELETE t
FROM transactions t
JOIN members m
ON t.member_id = m.member_id
LEFT JOIN (
    SELECT DISTINCT member_id
    FROM transactions
    WHERE borrow_date >= DATE_SUB(
        CURDATE(), INTERVAL 1 YEAR
    )
) recent
ON m.member_id = recent.member_id
WHERE recent.member_id IS NULL;

DELETE m
FROM members m
LEFT JOIN (
    SELECT DISTINCT member_id
    FROM transactions
    WHERE borrow_date >= DATE_SUB(
        CURDATE(), INTERVAL 1 YEAR
    )
) recent
ON m.member_id = recent.member_id
WHERE recent.member_id IS NULL;

SELECT * FROM authors;
SELECT * FROM books;
SELECT * FROM members;
SELECT * FROM transactions;

SELECT COUNT(*) FROM authors;
SELECT COUNT(*) FROM books;
SELECT COUNT(*) FROM members;
SELECT COUNT(*) FROM transactions;