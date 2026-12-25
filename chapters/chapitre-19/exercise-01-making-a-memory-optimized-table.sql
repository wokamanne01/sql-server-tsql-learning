/*
============================================================
Chapter 19: Making a Memory-Optimized Table
Exercise 01: Making a Memory-Optimized Table
============================================================
Objective:
You wish to make a memory-optimized table.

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
CREATE TABLE dbo.T1 (
        c1 INTEGER NOT NULL PRIMARY KEY NONCLUSTERED,
        c2 NCHAR(48) NOT NULL,
        INDEX ix_T1 HASH(c2) WITH (BUCKET_COUNT=8)
) WITH (MEMORY_OPTIMIZED=ON, DURABILITY=SCHEMA_AND_DATA);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Making a Memory-Optimized Table
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
