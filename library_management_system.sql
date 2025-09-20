-- library management system
-- Creating table schemas
DROP TABLE IF EXISTS branch;
CREATE TABLE branch 
(
	branch_id VARCHAR(15) PRIMARY KEY,
    manager_id VARCHAR(15),	
    branch_address VARCHAR(55),	
    contact_no VARCHAR(15)
);

DROP TABLE IF EXISTS employees;
CREATE TABLE employees 
(
    emp_id VARCHAR(15) PRIMARY KEY, 	
    emp_name VARCHAR(30), 	
    position VARCHAR(25),	
    salary INT,	
    branch_id VARCHAR(15) -- fkey
);

DROP TABLE IF EXISTS books;
CREATE TABLE books 
(
   isbn	VARCHAR(25) PRIMARY KEY,
   book_title VARCHAR(75),	
   category	VARCHAR(25),
   rental_price	FLOAT,
   status VARCHAR(25),	
   author VARCHAR(25),	
   publisher VARCHAR(25)
);

DROP TABLE IF EXISTS members;
CREATE TABLE members
(
member_id VARCHAR(25) PRIMARY KEY, 	
member_name VARCHAR(40), 	 
member_address 	VARCHAR(40),
reg_date DATE
);

DROP TABLE IF EXISTS issue_status;
CREATE TABLE issue_status 
(
  issued_id	VARCHAR(25) PRIMARY KEY,
  issued_member_id VARCHAR(25),	-- fkey
  issued_book_name VARCHAR(75),	
  issued_date DATE,	
  issued_book_isbn VARCHAR(25),	-- fkey
  issued_emp_id VARCHAR(25) -- fkey
);

DROP TABLE IF EXISTS return_status;
CREATE TABLE return_status 
(
return_id VARCHAR(25) PRIMARY KEY,	
issued_id VARCHAR(25),	-- fkey
return_book_name VARCHAR(75),	
return_date DATE,	
return_book_isbn VARCHAR(35)
);

--  FORIEGN KEY AND ER DIAGRAM
ALTER TABLE issue_status
ADD CONSTRAINT fk_members
FOREIGN KEY (issued_member_id)
REFERENCES members(member_id);

ALTER TABLE issue_status
ADD CONSTRAINT fk_isbn
FOREIGN KEY (issued_book_isbn)
REFERENCES books(isbn);

ALTER TABLE issue_status
ADD CONSTRAINT fk_empid
FOREIGN KEY (issued_emp_id)
REFERENCES employees(emp_id);

ALTER TABLE return_status
ADD CONSTRAINT fk_issueid
FOREIGN KEY (issued_id)
REFERENCES issue_status(issued_id);

ALTER TABLE employees
ADD CONSTRAINT fk_branchid
FOREIGN KEY (branch_id)
REFERENCES branch(branch_id);

SELECT * FROM books;
SELECT * FROM branch;
SELECT * FROM employees;
SELECT * FROM issue_status;
SELECT * FROM members;
SELECT * FROM return_status;

-- CRUD Operations
-- Task 1. Create a New Book Record - "978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.'"

INSERT INTO books(isbn,book_title,category,rental_price,status,author,publisher)
VALUES ('978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.');
SELECT * FROM books;

-- Task 2: Update an Existing Members Address

UPDATE branch
SET branch_address = '345 main st'
WHERE branch_id = 'B001';
SELECT * FROM branch;

-- Task 3: Delete a Record from the Issued Status Table 
-- Objective: Delete the record with issued_id = 'IS121' from the issue_status table.
DELETE FROM issue_status
WHERE issued_id = 'IS121';
SELECT * FROM issue_status;

-- Task 4: Retrieve All Books Issued by a Specific Employee**
-- Objective: Select all books issued by the employee with emp_id = 'E101'.

SELECT issued_book_name,issued_emp_id
FROM issue_status
WHERE issued_emp_id = 'E101';

-- Task 5: List Members Who Have Issued More Than One Book**
-- Objective: Use GROUP BY to find members who have issued more than one book.

SELECT 
      issued_emp_id, 
      COUNT(issued_id) total_books_issued
FROM issue_status
GROUP BY issued_emp_id
HAVING COUNT(issued_id) > 1
ORDER BY COUNT(issued_id) DESC;
	
-- CTAS (Create Table As Select)
-- Task 6:Create a table that contains book title with counts of its issued copies.

SELECT * FROM books;
SELECT * FROM issue_status;

CREATE TABLE count_of_issued_books AS
SELECT 
      b.book_title,
      COUNT(ist.issued_id) total_books_issued
FROM issue_status ist
JOIN books b
ON b.isbn = ist.issued_book_isbn
GROUP BY 1;

SELECT * FROM count_of_issued_books;

-- Data Analysis & Findings
-- Task 7. Retrieve All Books in a Specific Category
SELECT *
FROM books
WHERE category = 'Children';

-- Task 8: Find Total Rental Income by Category

SELECT 
      category,
      SUM(rental_price) total_income
FROM issue_status ist
JOIN books b
ON b.isbn = ist.issued_book_isbn
GROUP BY 1;

-- 9. List Members Who Registered in the Last 180 Days

INSERT INTO members(member_id,member_name,member_address,reg_date)
VALUES 
     ('C120','Tharun','592 pine st', 2025-07-03),
	 ('C121','Varun','999 main st', 2025-08-03);

SELECT  * 
FROM members
WHERE reg_date >= current_date() - interval 180 day;

-- 10. List Employees with Their Branch Manager's Name and their branch details
SELECT 
      e1.emp_id,
      e1.emp_name,
      e2.emp_name Manager_name,
      b.branch_address
FROM employees e1
JOIN branch b
ON e1.branch_id = b.branch_id
JOIN employees e2
ON e2.emp_id = b.manager_id;

-- Task 11. Create a Table of Books with Rental Price Above a Certain Threshold
CREATE TABLE rental_price_above_5 AS
SELECT * 
FROM books
WHERE rental_price > 5;
SELECT *
FROM rental_price_above_5;

-- Task 12: Retrieve the List of Books NOT YET Returned
SELECT DISTINCT I.issued_book_name
FROM issue_status I
LEFT OUTER JOIN return_status R
     ON R.issued_id = I.issued_id
WHERE R.return_id IS NULL ;

/*
Task 13: 
Identify Members with Overdue Books
Write a query to identify members who have overdue books (assume a 365-day return period). 
Display the member's_id, member's name, book title, issue date, and days overdue.
*/
SELECT 
      m.member_id,
      m.member_name,
      ist.issued_book_name,
      ist.issued_date,
      DATEDIFF(CURRENT_DATE, ist.issued_date) AS Over_due_days
FROM issue_status ist
JOIN members m
ON m.member_id = ist.issued_member_id
LEFT JOIN return_status rst
ON rst.issued_id = ist.issued_id
WHERE 
     DATEDIFF(CURRENT_DATE, ist.issued_date) > 365
ORDER BY 5;

/*
Task 14: Update Book Status on Return
Write a query to update the status of books in the books table to "Yes" 
when they are returned (based on entries in the return_status table)
*/

-- Manually updating return status of a book
SELECT * FROM books;
SELECT * FROM return_status;
SELECT * FROM issue_status;

INSERT INTO return_status(return_id,issued_id,return_date,book_quality)
VALUES ('RS119','IS134', CURRENT_DATE(),'Good');

SELECT * 
FROM books;
WHERE isbn = '978-0-375-41398-8';

SELECT * FROM issue_status
WHERE issued_book_isbn = '978-0-307-58837-1';

UPDATE books
SET status = 'Yes'
WHERE isbn = '978-0-375-41398-8';

SELECT * 
FROM books
WHERE isbn = '978-0-375-41398-8';

-- Automating the process

DELIMITER $$
CREATE PROCEDURE book_status_update(
                                     IN p_return_id VARCHAR(10),
                                     IN p_issued_id VARCHAR(10),
									 IN p_book_quality VARCHAR(15))
BEGIN
	DECLARE p_isbn VARCHAR(50);
    
    SELECT issued_book_isbn
    INTO p_isbn
    FROM issue_status
    WHERE issued_id = p_issued_id;
    
	INSERT INTO return_status(return_id,issued_id,return_date,book_quality)
    VALUES (p_return_id,p_issued_id, CURRENT_DATE(), p_book_quality);
    
    UPDATE books
    SET status = 'Yes'
    WHERE isbn = p_isbn;
END $$
DELIMITER ;

-- calling function
CALL book_status_update('RS120','IS135','Good');

-- testing function
SELECT * FROM issue_status
WHERE issued_book_isbn = '978-0-307-58837-1';

SELECT * 
FROM books
WHERE isbn = '978-0-307-58837-1';

/*
Task 15: Branch Performance Report
Create a query that generates a performance report for each branch, 
showing the number of books issued, the number of books returned, 
and the total revenue generated from book rentals.
*/
CREATE TABLE branch_performance
AS
SELECT 
    b.branch_id,
    COUNT(ist.issued_id) as number_of_book_issued,
    COUNT(rst.return_id) as number_of_book_return,
    SUM(bk.rental_price) as total_revenue
FROM issue_status as ist
JOIN 
	employees as e
	ON e.emp_id = ist.issued_emp_id
JOIN
	branch as b
	ON e.branch_id = b.branch_id
LEFT JOIN
	return_status as rst
	ON rst.issued_id = ist.issued_id
JOIN 
	books as bk
	ON ist.issued_book_isbn = bk.isbn
GROUP BY 1;

SELECT * FROM branch_performance;

/*
Task 16: CTAS: Create a Table of Active Members
Use the CREATE TABLE AS (CTAS) statement to create a new table active_members 
containing members who have issued at least one book in the last 6 months.
*/
SELECT * FROM members;
SELECT * FROM issue_status;

CREATE TABLE active_members
AS
SELECT * FROM members
WHERE member_id IN (
                    SELECT *
                    FROM issue_status
                    WHERE issued_date >= CURRENT_DATE - INTERVAL 1 year
                    );

SELECT * FROM active_members;


/*
Task 17: Find Employees with the Most Book Issues Processed
Write a query to find the top 3 employees who have processed the most book issues. 
Display the employee name, number of books processed, and their branch.
*/
SELECT e.emp_id,
       e.emp_name,
       b.*,
       count(issued_id) No_of_books_processed
FROM issue_status ist
JOIN 
	employees e
	ON e.emp_id = ist.issued_emp_id
JOIN 
	branch b
	ON b.branch_id = e.branch_id
GROUP BY 1
ORDER BY 4 DESC
LIMIT 3;

SELECT * FROM employees;


/*
Task 18: Stored Procedure
Objective: Create a stored procedure to manage the status of books in a library system.
    Description: Write a stored procedure that updates the status of a book based on its issuance or return. Specifically:
    If a book is issued, the status should change to 'no'.
    If a book is returned, the status should change to 'yes'.
*/
    
DELIMITER $$

CREATE PROCEDURE issue_book(
    IN p_issued_id VARCHAR(10),
    IN p_issued_member_id VARCHAR(30),
    IN p_issued_book_isbn VARCHAR(30),
    IN p_issued_emp_id VARCHAR(10)
)
BEGIN
    DECLARE v_status VARCHAR(10);
    
    -- Get the current status of the book
    SELECT status INTO v_status
    FROM books
    WHERE isbn = p_issued_book_isbn;

    -- Check if the book is available
    IF v_status = 'yes' THEN
        -- Insert into issued_status table
        INSERT INTO issue_status(
            issued_id, 
            issued_member_id, 
            issued_date, 
            issued_book_isbn, 
            issued_emp_id
        )
        VALUES (
            p_issued_id, 
            p_issued_member_id, 
            CURRENT_DATE(), 
            p_issued_book_isbn, 
            p_issued_emp_id
        );

        -- Update the book status to 'no'
        UPDATE books
        SET status = 'no'
        WHERE isbn = p_issued_book_isbn;

        -- Optional: show a success message (visible only in tools that support messages)
        SELECT CONCAT('Book records added successfully for book isbn: ', p_issued_book_isbn) AS message;
    ELSE
        -- Book not available message
        SELECT CONCAT('Sorry, the book is unavailable. Book ISBN: ', p_issued_book_isbn) AS message;
    END IF;
END$$

DELIMITER ;
    
-- Testing The function
SELECT * FROM books;
-- "'978-0-06-025492-6'" -- yes IS124
-- "'978-0-7432-7357-1'" -- no IS136
SELECT * FROM issue_status;
-- calling the function
CALL issue_book('IS155', 'C108', '978-0-06-025492-6', 'E104');
CALL issue_book('IS156', 'C108', '978-0-7432-7357-1', 'E104');
