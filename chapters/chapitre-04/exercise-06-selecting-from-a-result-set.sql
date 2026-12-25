/*
============================================================
Chapter 04: Selecting from a Result Set
Exercise 06: Selecting from a Result Set
============================================================
Objective:
You find it easier to think in terms of selecting a set of rows, and then selecting again from that result set.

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
SELECT DISTINCT
        s.PurchaseOrderNumber
FROM    Sales.SalesOrderHeader s
        INNER JOIN (SELECT  SalesOrderID
                    FROM    Sales.SalesOrderDetail
                    WHERE   UnitPrice BETWEEN 1000 AND 2000
                   ) d
            ON s.SalesOrderID = d.SalesOrderID;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Selecting from a Result Set
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
