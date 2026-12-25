/*
============================================================
Chapter 11: Generating a Row Set of Sequential Numbers
Exercise 14: Generating a Row Set of Sequential Numbers
============================================================
Objective:
You need to generate a row set with an arbitrary number of rows. For example, you want to generate one row per day in the year so that you can join to another table that might be missing rows for some of the days, with the goal of ultimatel

Environment:
Microsoft SQL Server 2022
SQL Server Management Studio (SSMS)

Database:
AdventureWorks2014 / TSQL_Practice (depending on exercise)

Author:
Anne WOKAM

Status:
Terminé et validé
============================================================
*/

-- Step 1: Review the source-derived SQL example below.
WITH ones AS (
    SELECT *
    FROM (VALUES (0), (1), (2), (3), (4),
                 (5), (6), (7), (8), (9)) AS numbers(x)
)
SELECT 1000*o1000.x + 100*o100.x + 10*o10.x + o1.x x
FROM ones o1, ones o10, ones o100, ones o1000
ORDER BY x;

If you like, you can restrict the number of rows returned by wrapping the main query inside of an
enclosing query that restricts the results. Be sure to keep the WITH clause first. Also specify an alias for the
new, enclosing query. The following example specifies n as the alias:

WITH ones AS (
    SELECT *
    FROM (VALUES (0), (1), (2), (3), (4),
                 (5), (6), (7), (8), (9)) AS numbers(x)
)
SELECT n.x FROM (
    SELECT 1000*o1000.x + 100*o100.x + 10*o10.x + o1.x x
    FROM ones o1, ones o10, ones o100, ones o1000
) n
WHERE n.x < 5000
ORDER BY x;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Generating a Row Set of Sequential Numbers
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
