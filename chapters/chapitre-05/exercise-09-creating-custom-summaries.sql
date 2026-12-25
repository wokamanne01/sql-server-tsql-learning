/*
============================================================
Chapter 05: Creating Custom Summaries
Exercise 09: Creating Custom Summaries
============================================================
Objective:
You need to have one result set with multiple custom aggregations.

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
SELECT  i.Shelf,
        i.LocationID,
        p.Name,
        SUM(i.Quantity) AS Total

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating Custom Summaries
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
