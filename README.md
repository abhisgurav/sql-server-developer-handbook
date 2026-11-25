# SQL Server Developer Handbook

A practical and structured reference for **Microsoft SQL Server and T-SQL**, covering database fundamentals, query writing, data manipulation, advanced querying techniques, performance optimization, and transaction management.

This handbook focuses on explaining SQL concepts through meaningful examples, sample databases, executable scripts, and real-world scenarios.

Whether you are learning SQL or improving your database development skills, this repository provides a structured path from fundamentals to advanced SQL Server concepts.

## Contents

- [Introduction](#introduction)
- [Learning Path](#learning-path)
- [Repository Structure](#repository-structure)
- [Sample Database](#sample-database)
- [Requirements](#requirements)
- [Documentation Standards](#documentation-standards)
- [Who Is This For?](#who-is-this-for)
- [Contributing](#contributing)
- [License](#license)

## Introduction

SQL is an essential skill for developers working with relational databases.

This handbook explores:

- Retrieving and manipulating relational data.
- Filtering, sorting, and aggregating records.
- Combining data from multiple tables.
- Writing reusable queries using CTEs and subqueries.
- Applying window functions for analytical operations.
- Understanding indexes and query execution plans.
- Managing transactions and data consistency.
- Identifying and improving inefficient queries.

All examples are designed for Microsoft SQL Server using T-SQL.

## Learning Path

### 1. SQL Fundamentals

Build a strong foundation in relational databases and SQL.

Topics:
- Introduction to Relational Databases
- Database, Tables, Rows and Columns
- SQL Data Types
- DDL, DML, DQL, DCL and TCL
- CREATE, ALTER and DROP
- INSERT, UPDATE and DELETE
- SELECT and DISTINCT
- NULL Handling

Documentation: `docs/01-sql-fundamentals/`

### 2. Filtering and Sorting

Learn how to retrieve specific records and control query output.

Topics:
- WHERE Clause
- AND, OR and NOT
- IN and BETWEEN
- LIKE and Wildcards
- IS NULL and IS NOT NULL
- ORDER BY
- TOP and OFFSET-FETCH

Documentation: `docs/02-filtering-and-sorting/`

### 3. Aggregations

Understand how to summarize and analyze data.

Topics:
- COUNT, SUM, AVG, MIN and MAX
- GROUP BY
- HAVING
- Aggregate Functions with NULL
- Conditional Aggregation
- GROUPING SETS

Documentation: `docs/03-aggregations/`

### 4. Joins

Learn how to retrieve related information from multiple tables.

Topics:
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN
- CROSS JOIN
- SELF JOIN
- Multiple Table Joins
- Join vs Subquery

Documentation: `docs/04-joins/`

### 5. Subqueries and CTEs

Explore techniques for structuring complex queries.

Topics:
- Single-Row Subqueries
- Multiple-Row Subqueries
- Correlated Subqueries
- EXISTS and NOT EXISTS
- Common Table Expressions
- Recursive CTEs
- CTE vs Subquery

Documentation: `docs/05-subqueries-and-ctes/`

### 6. Window Functions

Learn analytical SQL techniques without collapsing result rows.

Topics:
- OVER Clause
- PARTITION BY
- ROW_NUMBER
- RANK and DENSE_RANK
- LAG and LEAD
- FIRST_VALUE and LAST_VALUE
- Running Totals
- Moving Averages

Documentation: `docs/06-window-functions/`

### 7. Database Objects

Understand reusable database objects and their purpose.

Topics:
- Views
- Stored Procedures
- User-Defined Functions
- Triggers
- Temporary Tables
- Table Variables

Documentation: `docs/07-database-objects/`

### 8. Performance and Optimization

Learn how SQL Server processes queries and how to improve performance.

Topics:
- Clustered and Nonclustered Indexes
- Index Design Fundamentals
- Execution Plans
- Index Seek vs Index Scan
- SARGability
- Query Performance Analysis
- Statistics
- Parameter Sniffing Fundamentals

Documentation: `docs/08-performance-and-optimization/`

### 9. Transactions

Understand how SQL Server maintains data consistency.

Topics:
- Transaction Fundamentals
- ACID Properties
- BEGIN TRANSACTION
- COMMIT and ROLLBACK
- Transaction Isolation Levels
- Locks and Blocking
- Deadlocks
- TRY...CATCH and Error Handling

Documentation: `docs/09-transactions/`

## Repository Structure

```text
sql-server-developer-handbook/
│
├── docs/
│   ├── 01-sql-fundamentals/
│   ├── 02-filtering-and-sorting/
│   ├── 03-aggregations/
│   ├── 04-joins/
│   ├── 05-subqueries-and-ctes/
│   ├── 06-window-functions/
│   ├── 07-database-objects/
│   ├── 08-performance-and-optimization/
│   └── 09-transactions/
│
├── sql/
│   ├── 00-sample-database/
│   ├── 01-fundamentals/
│   ├── 02-filtering-and-sorting/
│   ├── 03-aggregations/
│   ├── 04-joins/
│   ├── 05-subqueries-and-ctes/
│   ├── 06-window-functions/
│   ├── 07-database-objects/
│   ├── 08-performance-and-optimization/
│   └── 09-transactions/
│
├── assets/
│   └── diagrams/
│
├── LICENSE
└── README.md
```

### Directory Responsibilities

| Directory | Description |
|---|---|
| `docs/` | Conceptual explanations, examples, and technical notes |
| `sql/` | Executable T-SQL scripts organized by topic |
| `sql/00-sample-database/` | Sample schema and data for demonstrations |
| `assets/` | Supporting diagrams and visual resources |

## Sample Database

Examples will use a consistent sample business database so that concepts can be understood in a realistic context.

Planned entities include:

- Employees
- Departments
- Customers
- Products
- Orders
- OrderDetails

The sample schema and seed data will be provided in `sql/00-sample-database/`.

## Requirements

- Microsoft SQL Server 2019 or later
- SQL Server Management Studio (SSMS) or Visual Studio Code with a SQL extension
- Basic understanding of relational databases

## Documentation Standards

Each topic aims to include:

1. Clear concept explanation.
2. Syntax and usage.
3. Practical T-SQL examples.
4. Sample input and expected output.
5. Important edge cases.
6. Performance considerations where relevant.
7. Common mistakes and interview questions.

SQL scripts should be independently understandable and should identify any prerequisites or dependencies.

## Who Is This For?

- Beginners learning SQL Server.
- .NET developers working with SQL Server databases.
- Backend developers improving database skills.
- Developers preparing for SQL technical interviews.
- Software engineers interested in query performance and database design.

## Contributing

Suggestions, corrections, and improvements are welcome.

Please ensure contributions:

- Follow SQL Server T-SQL syntax.
- Include clear explanations.
- Use meaningful example data.
- Avoid exposing credentials or sensitive information.
- Include expected results where applicable.

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
