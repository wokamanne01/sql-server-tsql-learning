/*
============================================================
Chapter 12: Displaying the Oldest Active Transaction
Exercise 02: Displaying the Oldest Active Transaction
============================================================
Objective:
Your transaction log is growing, and a backup of the log is not alleviating the issue. You fear an uncommitted transaction may be the cause of the transaction-log growth.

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
USE AdventureWorks2014;
GO
BEGIN TRANSACTION
DELETE Production.ProductProductPhoto
WHERE ProductID = 317;

DBCC OPENTRAN('AdventureWorks2014');

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Displaying the Oldest Active Transaction
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
