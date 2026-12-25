/*
============================================================
Chapter 13: Creating a Computed Column
Exercise 05: Creating a Computed Column
============================================================
Objective:
You need to save a calculation used when querying a table.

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
ALTER TABLE Production.TransactionHistory
ADD CostPerUnit AS (ActualCost/Quantity);

CREATE TABLE HumanResources.CompanyStatistic (
  CompanylD int NOT NULL,
  StockTicker char(4) NOT NULL,
  SharesOutstanding int NOT NULL,
  Shareholders int NOT NULL,
  AvgSharesPerShareholder AS (SharesOutstanding/Shareholders) PERSISTED);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating a Computed Column
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
