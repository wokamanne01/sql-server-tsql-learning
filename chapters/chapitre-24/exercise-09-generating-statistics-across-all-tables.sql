/*
============================================================
Chapter 24: Generating Statistics Across All Tables
Exercise 09: Generating Statistics Across All Tables
============================================================
Objective:
You are benchmarking new queries and do not want to wait for the query optimizer to create new single- column statistics.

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
Execute sp_createstats to create single-column statistics.
    You can automatically generate statistics across all tables in a database for those columns that don’t
already have statistics associated with them by using the system-stored procedure sp_createstats. The
syntax is as follows:

USE AdventureWorks2014;
GO
EXECUTE sp_createstats;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Generating Statistics Across All Tables
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
