/*
============================================================
Chapter 23: Forcing the Use of a Specific Index
Exercise 07: Forcing the Use of a Specific Index
============================================================
Objective:
You aren’t happy with the optimizer’s index choice. You want to force the use of a specific index in connection with a given table.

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
SELECT  ProductID, TransactionID, ReferenceOrderID
FROM    Production.TransactionHistory
        WITH (INDEX (IX_TransactionHistory_ProductID))
ORDER BY ProductID

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Forcing the Use of a Specific Index
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
