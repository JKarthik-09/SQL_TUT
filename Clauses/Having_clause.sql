
-- ============================================================================
-- SQL CLAUSE: HAVING
-- ============================================================================
-- Purpose:
-- The HAVING clause is used to filter groups created using GROUP BY.
-- It is commonly used with aggregate functions such as AVG(), SUM(),
-- COUNT(), MAX(), and MIN().
--
-- Difference:
-- WHERE filters individual rows before grouping.
-- HAVING filters groups after grouping.
-- ============================================================================


USE parks_and_recreation;


-- ============================================================================
-- 1. RETRIEVING ALL RECORDS
-- ============================================================================

SELECT *
FROM parks_and_recreation.employee_salary;


-- ============================================================================
-- 2. HAVING CLAUSE WITH GROUP BY AND AGGREGATE FUNCTIONS
-- ============================================================================

-- Q1) Find occupations whose average salary is greater than 50,000.
-- Consider only occupations whose names end with 'Manager'.

SELECT
    occupation,
    AVG(salary) AS avg_sal
FROM parks_and_recreation.employee_salary
WHERE occupation LIKE '%Manager'
GROUP BY occupation
HAVING avg_sal > 50000;

-- Explanation:
--
-- WHERE:
-- Filters individual employee records whose occupation ends with Manager.
--
-- GROUP BY:
-- Groups the remaining records according to occupation.
--
-- AVG():
-- Calculates the average salary for each occupation group.
--
-- HAVING:
-- Filters the groups and returns only those whose average salary
-- is greater than 50,000.
--
-- Note:
-- MySQL allows us to use the SELECT alias (avg_sal) inside HAVING.
-- We can also write HAVING AVG(salary) > 50000.


-- ============================================================================
-- 3. WHERE CLAUSE VS HAVING CLAUSE
-- ============================================================================

-- Q2) Retrieve employees whose occupation is either Office Manager
-- or City Manager and whose salary is greater than 50,000.

SELECT *
FROM parks_and_recreation.employee_salary
WHERE occupation IN ('Office Manager', 'City Manager')
  AND salary > 50000;

-- Explanation:
-- IN is used to check whether a column matches any value
-- from the specified list.
--
-- WHERE filters individual employee records.
-- No GROUP BY or HAVING is required here because we are not
-- performing any grouping or aggregate-based filtering.


-- ============================================================================
-- 4. GROUP BY WITH MULTIPLE AGGREGATE FUNCTIONS
-- ============================================================================

-- Q3) Calculate the average salary, maximum salary, minimum salary,
-- and employee count for each occupation.

SELECT
    occupation,
    AVG(salary) AS avg_salary,
    MAX(salary) AS max_salary,
    MIN(salary) AS min_salary,
    COUNT(*) AS emp_count
FROM parks_and_recreation.employee_salary
GROUP BY occupation;

-- Explanation:
--
-- AVG()   : Calculates the average salary for each occupation.
-- MAX()   : Returns the highest salary in each occupation.
-- MIN()   : Returns the lowest salary in each occupation.
-- COUNT() : Counts the total number of employee records per occupation.
--
-- GROUP BY creates occupation-based groups.
-- Each aggregate function performs its calculation within those groups.


-- ============================================================================
-- 5. HAVING WITH MULTIPLE AGGREGATE FUNCTIONS
-- ============================================================================

-- Q4) Display occupation-wise salary statistics only for occupations
-- whose average salary is greater than 50,000.

SELECT
    occupation,
    AVG(salary) AS avg_salary,
    MAX(salary) AS max_salary,
    MIN(salary) AS min_salary,
    COUNT(*) AS emp_count
FROM parks_and_recreation.employee_salary
GROUP BY occupation
HAVING AVG(salary) > 50000;

-- Explanation:
-- First, records are grouped according to occupation.
-- Aggregate functions calculate the required salary statistics.
-- Finally, HAVING filters the occupation groups based on average salary.
--
-- All selected aggregate calculations are performed for the qualifying
-- groups, but only groups satisfying the HAVING condition are returned.


-- ============================================================================
-- 6. USING WHERE AND HAVING TOGETHER
-- ============================================================================

-- Q5) Find occupations whose average salary is greater than 50,000,
-- considering only employees whose individual salary is greater than 40,000.

SELECT
    occupation,
    AVG(salary) AS avg_salary,
    COUNT(*) AS emp_count
FROM parks_and_recreation.employee_salary
WHERE salary > 40000
GROUP BY occupation
HAVING AVG(salary) > 50000;

-- Explanation:
--
-- WHERE:
-- Removes individual employees whose salary is 40,000 or less.
--
-- GROUP BY:
-- Groups the remaining employees according to occupation.
--
-- AVG():
-- Calculates the average salary using only the remaining records.
--
-- HAVING:
-- Returns only those occupation groups whose calculated average salary
-- is greater than 50,000.
--
-- Important:
-- WHERE and HAVING can be used together because they perform
-- different filtering operations.


-- ============================================================================
-- IMPORTANT CONCEPTS TO REMEMBER
-- ============================================================================

-- 1. WHERE filters individual records.
--
-- 2. GROUP BY creates groups based on identical column values.
--
-- 3. Aggregate functions perform calculations on groups.
--
-- 4. HAVING filters groups based on specified conditions.
--
-- 5. WHERE is logically processed before GROUP BY.
--
-- 6. HAVING is logically processed after GROUP BY.
--
-- 7. Aggregate functions generally cannot be used directly in WHERE.
--    Use HAVING when filtering based on aggregate calculations.
--
-- 8. WHERE and HAVING can be used together in the same query.
--
-- 9. HAVING can reference aggregate expressions and, in MySQL,
--    SELECT aliases.
--
-- 10. ORDER BY can be added after HAVING to sort the resulting groups.


-- ============================================================================
-- END OF HAVING CLAUSE
-- ============================================================================
