/*
============================================================
Chapter 23: Forcing a Statement Recompile
Exercise 02: Forcing a Statement Recompile
============================================================
Objective:
Normally, SQL Server saves the execution plan from a query so as to reuse that plan the next time the query is executed, perhaps with a different set of values. Your data is skewed, and plans for one set of values may work poorly for others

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
DECLARE @CarrierTrackingNumber nvarchar(25) = '5CE9-4D75-8F';

SELECT  SalesOrderID,
        ProductID,
        UnitPrice,
        OrderQty
FROM    Sales.SalesOrderDetail
WHERE   CarrierTrackingNumber = @CarrierTrackingNumber
ORDER BY SalesOrderID,
        ProductID
OPTION (RECOMPILE);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Forcing a Statement Recompile
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
