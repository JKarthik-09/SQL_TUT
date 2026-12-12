
-- ============================================================================
-- SQL CLAUSES: GROUP BY AND ORDER BY
-- ============================================================================
-- Topics Covered:
-- 1. GROUP BY
-- 2. Aggregate Functions
-- 3. GROUP BY with Multiple Columns
-- 4. ORDER BY
-- 5. Multi-Column Sorting
-- ============================================================================


USE parks_and_recreation;


-- ============================================================================
-- PART 1: GROUP BY CLAUSE
-- ============================================================================

-- GROUP BY is used to group records that share identical values
-- in one or more specified columns.
--
-- It is commonly used with aggregate functions such as:
--
-- SUM()   : Calculates the total.
-- COUNT() : Counts rows or non-NULL values.
-- AVG()   : Calculates the average.
-- MAX()   : Returns the maximum value.
-- MIN()   : Returns the minimum value.
--
-- GROUP BY produces one result row for each unique group.


-- 1. Retrieving All Records

SELECT *
FROM parks_and_recreation.employee_salary;


-- 2. GROUP BY with AVG()

-- Q1) Find the average salary for each occupation.

SELECT
    occupation,
    AVG(salary) AS avg_salary_per_occupation
FROM parks_and_recreation.employee_salary
GROUP BY occupation;

-- Explanation:
-- The GROUP BY clause groups employees according to their occupation.
-- AVG() calculates the average salary within each occupation group.
-- Each occupation appears once in the resulting output.


-- 3. GROUP BY with Multiple Aggregate Functions

-- Q2) Find the average, maximum, minimum age and number of employees
-- belonging to each gender.

SELECT
    gender,
    AVG(age) AS avg_age,
    MAX(age) AS max_age,
    MIN(age) AS min_age,
    COUNT(*) AS total_employees,
    COUNT(age) AS non_null_age_count
FROM parks_and_recreation.employee_demographics
GROUP BY gender;

-- Explanation:
-- Records are grouped according to gender.
--
-- AVG(age)   : Calculates the average age in each group.
-- MAX(age)   : Returns the highest age in each group.
-- MIN(age)   : Returns the lowest age in each group.
-- COUNT(*)   : Counts all rows in each group.
-- COUNT(age) : Counts only rows having a non-NULL age.
--
-- Multiple aggregate functions can be applied to the same group.


-- 4. GROUP BY Using Multiple Columns

-- Q3) Find the number of employees belonging to each combination
-- of gender and occupation.

SELECT
    gender,
    occupation,
    COUNT(*) AS employee_count
FROM parks_and_recreation.employee_demographics AS d
INNER JOIN parks_and_recreation.employee_salary AS s
    ON d.employee_id = s.employee_id
GROUP BY
    gender,
    occupation;

-- Explanation:
-- Here, we are grouping records using two columns.
--
-- First, records are grouped according to gender.
-- Then, within each gender, they are grouped according to occupation.
--
-- Each unique gender and occupation combination produces one result row.
--
-- Note: The INNER JOIN connects the demographic and salary records
-- using their common employee_id.


-- ============================================================================
-- PART 2: ORDER BY CLAUSE
-- ============================================================================

-- ORDER BY is used to sort the retrieved records according to
-- one or more specified columns.
--
-- Two sorting directions are available:
--
-- ASC  : Ascending order.
-- DESC : Descending order.
--
-- ASC is the default sorting direction if no direction is specified.


-- 1. Retrieving All Records

SELECT *
FROM parks_and_recreation.employee_demographics;


-- 2. Sorting Using a Single Column

SELECT *
FROM parks_and_recreation.employee_demographics
ORDER BY age ASC;

-- Explanation:
-- The records are arranged according to age in ascending order.
-- The youngest employees appear first.


-- 3. Sorting in Descending Order

SELECT *
FROM parks_and_recreation.employee_demographics
ORDER BY age DESC;

-- Explanation:
-- The records are arranged according to age in descending order.
-- The oldest employees appear first.


-- 4. Sorting Using Multiple Columns

SELECT *
FROM parks_and_recreation.employee_demographics
ORDER BY gender, age;

-- Explanation:
-- When multiple columns are specified in ORDER BY:
--
-- 1. The first column is used as the primary sorting criterion.
-- 2. The second column is used to sort records having the same
--    value in the first column.
--
-- Here:
-- Gender is sorted first in ascending order.
-- Age is sorted in ascending order within each gender.


-- 5. Different Sorting Directions for Multiple Columns

SELECT *
FROM parks_and_recreation.employee_demographics
ORDER BY gender ASC, age DESC;

-- Explanation:
-- Gender is arranged in ascending order.
-- Employees within each gender group are arranged according to age
-- in descending order.


-- 6. Sorting Using an Aggregate Result

SELECT
    occupation,
    AVG(salary) AS avg_salary
FROM parks_and_recreation.employee_salary
GROUP BY occupation
ORDER BY avg_salary DESC;

-- Explanation:
-- First, employees are grouped according to occupation.
-- Then, the average salary is calculated for each occupation.
-- Finally, the grouped results are sorted according to average salary
-- in descending order.
--
-- This demonstrates that GROUP BY and ORDER BY can be used together.


-- ============================================================================
-- IMPORTANT CONCEPTS TO REMEMBER
-- ============================================================================

-- 1. GROUP BY groups records; ORDER BY sorts records.
--
-- 2. GROUP BY is commonly used with aggregate functions.
--
-- 3. Multiple columns can be specified in GROUP BY.
--
-- 4. Multiple columns can also be specified in ORDER BY.
--
-- 5. GROUP BY does not guarantee a particular output order.
--    Use ORDER BY whenever a specific sorting order is required.
--
-- 6. COUNT(*) counts rows, whereas COUNT(column_name) ignores NULL values.
--
-- 7. ORDER BY can sort the results produced by GROUP BY.
--
-- 8. SQL also provides HAVING to filter grouped results.
--    Unlike WHERE, HAVING can filter groups based on aggregate calculations.


-- ============================================================================
-- END OF GROUP BY AND ORDER BY
-- ============================================================================
