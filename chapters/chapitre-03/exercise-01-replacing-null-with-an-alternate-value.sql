/*
============================================================
Chapter 03: Replacing NULL with an Alternate Value
Exercise 01: Replacing NULL with an Alternate Value
============================================================
Objective:
You are selecting rows from a table, and your results contain NULL values. You would like to replace the NULL values with an alternate value.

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
SELECT  h.SalesOrderID,
        h.CreditCardApprovalCode,
        CreditApprovalCode_Display = ISNULL(h.CreditCardApprovalCode,
                                            '**NO APPROVAL**')
FROM    Sales.SalesOrderHeader h
WHERE   h.SalesOrderID BETWEEN 43735 AND 43740;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Replacing NULL with an Alternate Value
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
