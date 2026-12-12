
-- ============================================================================
-- SQL CLAUSE: SELECT
-- ============================================================================
-- Purpose:
-- The SELECT statement is used to retrieve data from one or more columns
-- of a database table.
-- ============================================================================


-- 1. Selecting a Database

USE parks_and_recreation;


-- 2. Retrieving All Columns

SELECT *
FROM employee_demographics;

-- The asterisk (*) is used to retrieve all columns from the specified table.


-- 3. Accessing Tables Using Database Name

-- What if the table belongs to another database?
-- We can specify the database name followed by the table name.

SELECT *
FROM parks_and_recreation.employee_demographics;

-- Syntax:
-- database_name.table_name


-- 4. Selecting Specific Columns

-- Instead of retrieving every column, we can select only the columns
-- that we want to display.

SELECT
    employee_id,
    first_name,
    gender
FROM employee_demographics;

-- This query retrieves only employee_id, first_name, and gender
-- from the employee_demographics table.


-- 5. Performing Arithmetic Operations

-- SQL allows us to perform mathematical operations within SELECT statements.
-- The standard arithmetic precedence is:
--
-- Parentheses       ()
-- Multiplication   *
-- Division         /
-- Addition         +
-- Subtraction      -
--
-- Exponentiation can be performed using functions such as POW() in MySQL.
-- Parentheses can be used to control the order of evaluation.


-- 6. DISTINCT Keyword

-- DISTINCT is a SQL keyword used with SELECT to retrieve unique
-- combinations of values from the selected columns.

-- First, retrieve all records:

SELECT *
FROM employee_demographics;


-- Now, retrieve only unique combinations of the selected columns:

SELECT DISTINCT
    first_name,
    last_name,
    age
FROM employee_demographics;

-- The DISTINCT keyword eliminates duplicate combinations
-- across all the selected columns.
--
-- For example, if two employees have the same first_name,
-- last_name, and age, only one matching combination is returned.


-- ============================================================================
-- END OF SELECT CLAUSE
-- ============================================================================
