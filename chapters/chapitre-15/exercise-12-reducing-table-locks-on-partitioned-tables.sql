/*
============================================================
Chapter 15: Reducing Table Locks on Partitioned Tables
Exercise 12: Reducing Table Locks on Partitioned Tables
============================================================
Objective:
Your partitioned table is incurring an excessive number of table locks, and you want to reduce them as much as you can.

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
ALTER TABLE dbo.WebSiteHits SET (LOCK_ESCALATION = AUTO);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Reducing Table Locks on Partitioned Tables
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
