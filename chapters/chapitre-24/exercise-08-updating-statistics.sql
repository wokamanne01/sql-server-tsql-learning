/*
============================================================
Chapter 24: Updating Statistics
Exercise 08: Updating Statistics
============================================================
Objective:
You have created some statistics on a table in your database and now want to update them immediately.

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
UPDATE STATISTICS table | view
        [
        {
        {  index | statistics_name }
        |  (  {  index |statistics_name } [ ,...n ] )
        }
        ]
        [        WITH
        [
        [  FULLSCAN ]
        |  SAMPLE number { PERCENT | ROWS }
        |  RESAMPLE
        ]
        [  ,  ]  [  ALL | COLUMNS | INDEX ]
        [  [  ,  ]  NORECOMPUTE ]
        ]

USE AdventureWorks2014;
GO
UPDATE STATISTICS Sales.Customer
WITH FULLSCAN;

USE MegaCorpData;
GO
UPDATE STATISTICS dbo.WebSiteHits
WITH INCREMENTAL = ON;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Updating Statistics
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
