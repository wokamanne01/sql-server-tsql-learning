/*
============================================================
Chapter 10: Working with Dates and Times Across National
Exercise 15: Working with Dates and Times Across National
============================================================
Objective:
When exchanging data with a company in a different country, dates either are converted incorrectly or generate an error when being imported.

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
Use one of the ISO-8601 date formats to ensure that the date/time value is unambiguous.

SELECT 'sysdatetime' AS ConversionType, 126 AS Style,
        CONVERT(varchar(30), SYSDATETIME(), 126) AS [Value] UNION ALL
SELECT 'sysdatetime', 127,
        CONVERT(varchar(30), SYSDATETIME(), 127) UNION ALL
SELECT 'getdate', 126,
        CONVERT(varchar(30), GETDATE(), 126) UNION ALL
SELECT 'getdate', 127,
         CONVERT(varchar(30), GETDATE(), 127);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Working with Dates and Times Across National
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
