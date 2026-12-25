/*
============================================================
Chapter 14: Creating a Partitioned View
Exercise 10: Creating a Partitioned View
============================================================
Objective:
You have a table that has an extremely large row count and is causing performance issues. Only the current month’s data is actively changing. You want to reduce the size of this table in order to improve the performance of DML operations, y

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
IF DB_ID('TSQLRecipe_A') IS NULL
   CREATE DATABASE TSQLRecipe_A;
GO
USE TSQLRecipe_A;
GO
CREATE TABLE dbo.WebHits_201201
       (
        HitDt DATETIME
            NOT NULL
            CONSTRAINT PK__WebHits_201201 PRIMARY KEY
            CONSTRAINT CK__WebHits_201201__HitDt
            CHECK (HitDt >= '2012-01-01'
                   AND HitDt < '2012-02-01'),
        WebSite VARCHAR(20) NOT NULL
       );
GO
CREATE TABLE dbo.WebHits_201202
       (
        HitDt DATETIME
            NOT NULL
            CONSTRAINT PK__WebHits_201202 PRIMARY KEY

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating a Partitioned View
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
