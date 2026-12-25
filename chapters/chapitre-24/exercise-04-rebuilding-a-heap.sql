/*
============================================================
Chapter 24: Rebuilding a Heap
Exercise 04: Rebuilding a Heap
============================================================
Objective:
You have a table in the database that does not have a clustered index and is a heap. You have noticed that this table is nearly 90 percent fragmented, littered with forwarding pointers, and you want to defragment the table.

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
USE AdventureWorks2014;
GO
-- Create an unindexed table based on another table
SELECT ShiftID, Name, StartTime, EndTime, ModifiedDate
INTO dbo.Heap_Shift
FROM HumanResources.Shift;

USE AdventureWorks2014;
GO
SELECT type_desc
FROM sys.indexes
WHERE object_id = OBJECT_ID('Heap_Shift');

If I want to rebuild the heap, I can issue the following ALTER TABLE command:

USE AdventureWorks2014;
GO
ALTER TABLE dbo.Heap_Shift REBUILD;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Rebuilding a Heap
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
