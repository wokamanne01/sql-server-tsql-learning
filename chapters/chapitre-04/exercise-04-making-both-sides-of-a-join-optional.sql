/*
============================================================
Chapter 04: Making Both Sides of a Join Optional
Exercise 04: Making Both Sides of a Join Optional
============================================================
Objective:
You want the effect of a left and a right outer join at the same time.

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
SELECT  soh.SalesOrderID,
        sr.SalesReasonID,
        sr.Name
FROM    Sales.SalesOrderHeader soh
        FULL OUTER JOIN Sales.SalesOrderHeaderSalesReason sohsr
            ON soh.SalesOrderID = sohsr.SalesOrderID
        FULL OUTER JOIN Sales.SalesReason sr
            ON sr.SalesReasonID = sohsr.SalesReasonID;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Making Both Sides of a Join Optional
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
