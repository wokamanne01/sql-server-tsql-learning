/*
============================================================
Chapter 19: Creating a Memory-Optimized Table Variable
Exercise 02: Creating a Memory-Optimized Table Variable
============================================================
Objective:
You wish to utilize a table variable as a memory-optimized table.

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
CREATE TYPE dbo.imTV AS TABLE (
        Col1 INTEGER NOT NULL,
        INDEX ix_imTV1 HASH(Col1) WITH (BUCKET_COUNT=8)
) WITH (MEMORY_OPTIMIZED=ON);
GO
DECLARE @imTV dbo.imTV;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating a Memory-Optimized Table Variable
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
