/*
============================================================
Chapter 03: Returning the First Non-NULL Value from a List
Exercise 02: Returning the First Non-NULL Value from a List
============================================================
Objective:
You have a list of values that may contain NULLs, and you would like to return the first non-NULL value from your list.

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
SELECT  c.CustomerID,
        SalesPersonPhone = spp.PhoneNumber,
        CustomerPhone = pp.PhoneNumber,
        PhoneNumber = COALESCE(pp.PhoneNumber, spp.PhoneNumber, '**NO PHONE**')
FROM    Sales.Customer c
        LEFT OUTER JOIN Sales.Store s
            ON c.StoreID = s.BusinessEntityID

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Returning the First Non-NULL Value from a List
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
