/*
============================================================
Chapter 07: Finding Gaps in a Sequence of Numbers
Exercise 11: Finding Gaps in a Sequence of Numbers
============================================================
Objective:
You have a table with a series of numbers that has gaps in the series. You want to find these gaps.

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
CREATE TABLE #Gaps (col1 INTEGER PRIMARY KEY CLUSTERED);

INSERT INTO #Gaps (col1)
VALUES (1), (2), (3),
       (50), (51), (52), (53), (54), (55),
       (100), (101), (102),
       (500),
       (950), (951), (952),
       (954);

-- Compare the value of the current row to the next row.
-- If > 1, then there is a gap.
WITH cte AS
(
SELECT  col1 AS CurrentRow,
        LEAD(col1, 1, NULL) OVER (ORDER BY col1) AS NextRow
FROM    #Gaps
)
SELECT  cte.CurrentRow + 1 AS [Start of Gap],
        cte.NextRow - 1 AS [End of Gap]
FROM    cte
WHERE   cte.NextRow - cte.CurrentRow > 1;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Finding Gaps in a Sequence of Numbers
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
