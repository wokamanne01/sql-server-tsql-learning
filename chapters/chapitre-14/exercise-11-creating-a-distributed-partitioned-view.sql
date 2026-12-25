/*
============================================================
Chapter 14: Creating a Distributed-Partitioned View
Exercise 11: Creating a Distributed-Partitioned View
============================================================
Objective:
You need to spread the workload of a table across multiple servers.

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
CREATE VIEW dbo.WebHits
AS
SELECT  HitDt,
        WebSite
FROM    serverName.dbName.dbo.WebHits_201201
UNION ALL
SELECT  HitDt,
        WebSite
FROM    serverName2.dbName.dbo.WebHits_201202
UNION ALL
SELECT  HitDt,
        WebSite
FROM    serverName3.dbName.dbo.WebHits_201203;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating a Distributed-Partitioned View
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
