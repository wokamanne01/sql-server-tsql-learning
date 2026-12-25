/*
============================================================
Chapter 07: Generating an Incrementing Row Number
Exercise 06: Generating an Incrementing Row Number
============================================================
Objective:
You need to have a query return total sales information. You need to include a row number for each row that corresponds to the order of the date of the purchase (so as to show the sequence of the transactions), and the numbering needs to st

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
SELECT TOP 10
        AccountNumber,
        OrderDate,
        TotalDue,
        ROW_NUMBER() OVER (PARTITION BY AccountNumber ORDER BY OrderDate) AS RowNumber
FROM    AdventureWorks2014.Sales.SalesOrderHeader
ORDER BY AccountNumber;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Generating an Incrementing Row Number
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
