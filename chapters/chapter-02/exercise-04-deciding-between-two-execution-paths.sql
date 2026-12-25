/*
============================================================
Chapter 02: Deciding Between Two Execution Paths
Exercise 04: Deciding Between Two Execution Paths
============================================================
Objective:
You want control over which of two possible code paths is taken.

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
DECLARE @QuerySelector int = 3;
IF @QuerySelector = 1
BEGIN

SELECT TOP 3 ProductID, Name, Color
   FROM Production.Product
   WHERE Color = 'Silver'
   ORDER BY Name;
END
   ELSE
BEGIN
   SELECT TOP 3 ProductID, Name, Color
   FROM Production.Product
   WHERE Color = 'Black'
   ORDER BY Name;
END;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Deciding Between Two Execution Paths
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
