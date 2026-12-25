/*
============================================================
Chapter 10: Displaying the Integer Representations for Parts
Exercise 08: Displaying the Integer Representations for Parts
============================================================
Objective:
You need to separate a date into individual columns for year, month, and date.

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
SELECT  TOP (5)
        ProductID,
        EndDate,
        DATEPART(YEAR, EndDate) AS [Year],
        DATEPART(MONTH, EndDate) AS [Month],
        DATEPART(DAY, EndDate) AS [Day]
FROM    Production.ProductCostHistory
WHERE   EndDate IS NOT NULL
ORDER BY ProductID;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Displaying the Integer Representations for Parts
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
