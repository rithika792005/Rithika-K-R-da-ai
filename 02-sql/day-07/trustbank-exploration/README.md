# TrustBank Database Exploration

## Objective
To explore the TrustBank database and understand its tables, structure, and data using MySQL.

## Tools Used
- MySQL
- MySQL Workbench
- SQL

## Tasks Completed

1. Connected to the MySQL database using MySQL Workbench.
2. Selected the `trustbank` database.
3. Viewed the available tables using `SHOW TABLES`.
4. Checked table structures using `DESCRIBE`.
5. Retrieved branch details using `SELECT * FROM branches;`.
6. Explored customer, account, transaction, and loan records.

## SQL Queries Used

```sql
SHOW DATABASES;

USE trustbank;

SHOW TABLES;

DESCRIBE customers;

DESCRIBE transactions;

SELECT * FROM branches;

SELECT * FROM customers LIMIT 10;

SELECT * FROM accounts LIMIT 10;

SELECT * FROM transactions LIMIT 20;

SELECT * FROM loans LIMIT 10;

SELECT COUNT(*) FROM transactions;
```

## Screenshot

The screenshot below shows the branch details retrieved from the TrustBank database.

![TrustBank Branches](day-07-branches.png)

## Learning Outcome

Learned how to connect to a MySQL database, explore tables, understand table structures, and retrieve records using basic SQL queries.
