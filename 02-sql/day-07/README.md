# Day 1 – SQL Foundations

## 1. SQL, MySQL, RDBMS and MySQL Workbench

- **SQL:** SQL stands for Structured Query Language. It is used to store, retrieve, update and delete data in a database.
- **MySQL:** MySQL is a relational database management system that uses SQL to manage data.
- **RDBMS:** RDBMS stands for Relational Database Management System. It stores data in tables with rows and columns and connects related tables.
- **MySQL Workbench:** MySQL Workbench is a graphical tool used to write SQL queries, manage databases and view table data.

## 2. Client vs Server

- **Client:** A client is an application or system that sends requests to a server.
- **Server:** A server receives client requests, processes them and sends responses.

**My understanding:** MySQL Workbench acts as a client. MySQL Server stores and manages the database and processes SQL queries sent by the client.

## 3. Primary Key vs Foreign Key

- **Primary Key:** A primary key uniquely identifies each record in a table. It cannot contain duplicate or NULL values.
- **Foreign Key:** A foreign key is a column that connects one table to another by referring to a key in the related table.

**TrustBank Example:**
- `customer_id` in the Customers table can be a primary key.
- `customer_id` in the Accounts table can be a foreign key referring to the Customers table.

## 4. Types of Bank Accounts

- **Savings Account:** A bank account mainly used by individuals to save money and earn interest.
- **Current Account:** An account mainly used by businesses for frequent deposits and withdrawals.
- **Fixed Deposit (FD):** Money deposited in a bank for a fixed period at a specified interest rate.

## 5. Banking Terms

- **NPA (Non-Performing Asset):** A loan or advance becomes an NPA when the borrower fails to pay interest or principal for the specified period, generally more than 90 days.
- **CASA (Current Account Savings Account):** CASA refers to the total deposits held in current and savings accounts by a bank.

## Day 1 Learning Summary

Today, I learned the basic concepts of SQL, MySQL, RDBMS and MySQL Workbench. I understood the difference between a client and server, primary key and foreign key, and basic banking terms such as Savings Account, Current Account, FD, NPA and CASA.
