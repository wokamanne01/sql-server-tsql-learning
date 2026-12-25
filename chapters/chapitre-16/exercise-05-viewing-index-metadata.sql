/*
============================================================
Chapter 16: Viewing Index Metadata
Exercise 05: Viewing Index Metadata
============================================================
Objective:
You have created indexes in your database. Now, you need some mechanism for tracking where they have been created and what the names, types, and columns are that define them.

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
EXEC sp_helpindex 'HumanResources.Employee';

USE AdventureWorks2014;
GO
SELECT index_name = SUBSTRING(name, 1,30) ,
               allow_row_locks,
               allow_page_locks,
               is_disabled,
               fill_factor,
               has_filter
       FROM sys.indexes
       WHERE object_id = OBJECT_ID('HumanResources.Employee');

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Viewing Index Metadata
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
