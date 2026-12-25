/*
============================================================
Chapter 22: Viewing Statistics for Cached Plans
Exercise 03: Viewing Statistics for Cached Plans
============================================================
Objective:
You need to determine the number of reads or writes that occur when a query is executed.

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
DBCC FREEPROCCACHE;
GO
USE AdventureWorks2014;
GO
SELECT BusinessEntityID, TerritoryID, SalesQuota
FROM Sales.SalesPerson;

USE AdventureWorks2014;
GO
SELECT  t.text,
st.total_logical_reads,
st.total_physical_reads,

SELECT BusinessEntityID...  2               8                0             0

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Viewing Statistics for Cached Plans
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
