/*
============================================================
Chapter 02: Repeatedly Executing a Section of Code
Exercise 10: Repeatedly Executing a Section of Code
============================================================
Objective:
You want to repeatedly execute a section of code until a condition is no longer true.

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
-- Declare variables
DECLARE @AWTables TABLE (SchemaTable varchar(100));
DECLARE @TableName varchar(100);

-- Insert table names into the table variable
INSERT @AWTables (SchemaTable)
   SELECT TABLE_SCHEMA + '.' + TABLE_NAME
   FROM INFORMATION_SCHEMA.tables
   WHERE TABLE_TYPE = 'BASE TABLE'
   ORDER BY TABLE_SCHEMA + '.' + TABLE_NAME;

-- Report on each table using sp_spaceused
WHILE (SELECT COUNT(*) FROM @AWTables) > 0
BEGIN
   SELECT TOP 1 @TableName = SchemaTable
   FROM @AWTables
   ORDER BY SchemaTable;

EXEC sp_spaceused @TableName;
   DELETE @AWTables
   WHERE SchemaTable = @TableName;
END;

Execute this code, and you will get multiple result sets—one for each table—similar to the following:

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Repeatedly Executing a Section of Code
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
