/*
============================================================
Chapter 16: Reducing Index Size
Exercise 18: Reducing Index Size
============================================================
Objective:
You have discovered that your indexes are significantly large. You need to reduce the size of these indexes without altering the definition of the index.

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
Use AdventureWorks2014;
GO
CREATE NONCLUSTERED INDEX NCI_SalesOrderDetail_CarrierTrackingNumber
  ON Sales.SalesOrderDetail (CarrierTrackingNumber)
  WITH (DATA_COMPRESSION = PAGE);

Use AdventureWorks2014;
GO
ALTER INDEX NCI_SalesOrderDetail_CarrierTrackingNumber
  ON Sales.SalesOrderDetail
  REBUILD WITH (DATA_COMPRESSION = ROW);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Reducing Index Size
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
