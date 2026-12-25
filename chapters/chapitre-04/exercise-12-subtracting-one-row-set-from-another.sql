/*
============================================================
Chapter 04: Subtracting One Row Set from Another
Exercise 12: Subtracting One Row Set from Another
============================================================
Objective:
You want to subtract one set of rows from another. For example, you want to subtract component ID numbers from a list of product ID numbers so as to find those products that are at the top of the heap and are not themselves part of some lar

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
SELECT  P.ProductID
FROM    Production.Product P
EXCEPT
SELECT  BOM.ComponentID
FROM    Production.BillOfMaterials BOM;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Subtracting One Row Set from Another
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
