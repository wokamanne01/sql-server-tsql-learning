/*
============================================================
Chapter 05: Restricting a Result Set to Groups of Interest
Exercise 05: Restricting a Result Set to Groups of Interest
============================================================
Objective:
You do not want to return all of the rows that could be returned by an aggregation; instead, you want only the rows where the aggregation itself is filtered. For example, you want to report on the reasons that the product was scrapped, but 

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
SELECT  s.Name,
        COUNT(w.WorkOrderID) AS Cnt
FROM    Production.ScrapReason s
        INNER JOIN Production.WorkOrder w
            ON s.ScrapReasonID = w.ScrapReasonID
GROUP BY s.Name
HAVING  COUNT(*) > 50;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Restricting a Result Set to Groups of Interest
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
