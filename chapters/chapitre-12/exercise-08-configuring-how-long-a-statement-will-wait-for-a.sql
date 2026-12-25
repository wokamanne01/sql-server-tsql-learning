/*
============================================================
Chapter 12: Configuring How Long a Statement Will Wait for a
Exercise 08: Configuring How Long a Statement Will Wait for a
============================================================
Objective:
You need to extend how long a transaction can wait if it is blocked by another transaction.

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
SET LOCK_TIMEOUT timeout_period

USE AdventureWorks2014;
GO
BEGIN TRAN
UPDATE Production.ProductInventory
SET Quantity = 400
WHERE ProductID = 1 AND LocationID = 1;

USE AdventureWorks2014;
GO
SET LOCK_TIMEOUT 1000;
UPDATE Production.ProductInventory
SET Quantity = 406
WHERE ProductID = 1 AND LocationID = 1;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Configuring How Long a Statement Will Wait for a
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
