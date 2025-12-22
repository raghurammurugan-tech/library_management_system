# 📚 Library Management System – SQL Based Data Project

## Executive Summary

The **Library Management System** is a SQL-based relational database project designed to digitize and streamline library operations.  
It enables structured management of **books, members, employees, branches, and transactional records** such as book issues and returns.

The system replaces manual record-keeping with a **centralized, query-driven database**, improving **data accuracy, operational efficiency, and management visibility**.

This project demonstrates practical skills in **SQL, relational database design, and data analysis**, aligned with real-world enterprise data systems.

---

## Business Problem Statement

Traditional library systems often rely on manual registers or fragmented digital records, leading to:

- Data inconsistency and duplication  
- Difficulty tracking issued and available books  
- Limited visibility into library usage patterns  
- Time-consuming audits and reporting  

These challenges restrict informed decision-making and operational efficiency.

---

## Solution Overview

This project implements a **normalized relational database** that:

- Maintains centralized records for books, members, employees, and branches  
- Tracks issue and return transactions accurately  
- Enforces data integrity using constraints and relationships  
- Enables analytical queries for operational and management insights  

---

## System Architecture (High Level)

- **Data Source Layer:** CSV files containing structured raw data  
- **Database Layer:** MySQL relational schema  
- **Query Layer:** SQL scripts for data insertion, transactions, and reporting  

---

## Database Design

The database follows **normalization principles** and uses primary–foreign key relationships to maintain referential integrity.

### Core Entities
- **Books**
- **Members**
- **Employees**
- **Branches**
- **Issued Status**
- **Return Status**

An Entity Relationship Diagram (ERD) is included to visually represent the schema.

---

## Key Features

- Centralized book inventory management  
- Member and employee data management  
- Issue and return transaction tracking  
- Branch-wise data organization  
- SQL-based analytical and operational reporting  

---

## Sample SQL Queries (Business Insights)

### 1. Most Frequently Issued Books
```sql 
SELECT b.book_name, COUNT(i.book_id) AS issue_count
FROM issued_status i
JOIN books b ON i.book_id = b.book_id
GROUP BY b.book_name
ORDER BY issue_count DESC;
```
**Business Insight**: Identifies high-demand books for procurement decisions.

### 2. Currently Issued (Not Returned) Books
```sql
SELECT 
    m.member_name,
    b.book_name,
    i.issue_date
FROM issued_status i
LEFT JOIN return_status r 
    ON i.issue_id = r.issue_id
JOIN members m 
    ON i.member_id = m.member_id
JOIN books b 
    ON i.book_id = b.book_id
WHERE r.return_date IS NULL;
 ```
**Business Insight**: Identifies books that are currently in circulation and members holding them, enabling the library to monitor overdue risks, enforce return policies, and improve overall resource utilization.

## Project Structure
 ``` text
library_management_system/
│
├── books.csv                # Book master data
├── members.csv              # Member information
├── employees.csv            # Employee details
├── branch.csv               # Branch data
├── issued_status.csv        # Book issue transactions
├── return_status.csv        # Book return transactions
│
├── library_management_system.sql   # Database schema
├── insert_queries.sql              # Data insertion scripts
├── insert_queries2.sql             # Additional insert scripts
│
├── ERD_LMsystem.mwb          # ERD (MySQL Workbench)
├── ERD_lms.png               # ERD image
└── README.md
 ```
### Skills Demonstrated

- SQL (Joins, Aggregations, Constraints, Subqueries)
- Relational Database Design & Normalization
- Data Integrity & Transaction Handling
- Business-driven analytical querying
- Structured data documentation

### Outcomes & Business Impact

- Improved accuracy of library records
- Faster issue and return processing
- Real-time visibility into inventory and usage
- Strong foundation for analytics and reporting

### Future Enhancements

- Web-based interface using Flask or Django
- Role-based access control
- Analytics dashboards (Power BI / Tableau)
- Cloud-hosted database deployment
- Automated reporting workflows

### Conclusion

The Library Management System demonstrates the ability to design and implement a business-oriented SQL database solution.
It reflects readiness for Data Analyst, SQL Developer, and Business Systems roles in enterprise environments.
