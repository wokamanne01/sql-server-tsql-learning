/*
============================================================
Chapter 16: User Table Access During Index Creation
Exercise 11: User Table Access During Index Creation
============================================================
Objective:
Users must have continued access throughout the creation of indexes.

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
CREATE NONCLUSTERED INDEX NCI_ProductVendor_MinOrderQty
  ON Purchasing.ProductVendor(MinOrderQty)
  WITH (ONLINE = ON); -- Online option is an Enterprise Edition feature

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
User Table Access During Index Creation
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
