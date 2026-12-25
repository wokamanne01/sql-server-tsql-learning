/*
============================================================
Chapter 10: Displaying the String Value for Part of a Date
Exercise 07: Displaying the String Value for Part of a Date
============================================================
Objective:
You need to return the name of the month and the day of the week for a specific date.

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
        DATENAME(MONTH, EndDate) AS MonthName,
        DATENAME(WEEKDAY, EndDate) AS WeekDayName
FROM    Production.ProductCostHistory
WHERE   EndDate IS NOT NULL
ORDER BY ProductID;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Displaying the String Value for Part of a Date
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
