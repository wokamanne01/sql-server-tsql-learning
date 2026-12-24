/*
====================================================
CHAPTER 02 - T-SQL RECIPES
Exercise 10: Repeatedly Executing a Section of Code
====================================================

Objective:
You want to repeatedly execute a section of code until a condition is no longer true.

Environment:
SQL Server 2022 Express Edition
Database: Verify prerequisites for this recipe

Author: Anne WOKAM
Status: Pending validation
Implementation: Reference-only - requires implementation and testing
====================================================
*/

-- Step 1: Review prerequisites and prepare an isolated test database.
-- Step 2: Adapt the example below before executing.
-- No modifying SQL has been enabled automatically.

/*
====================================================
REFERENCE EXCERPT - NOT EXECUTABLE AS-IS
====================================================
Write a WHILE statement using the following example as a template. In the example, the system-stored
procedure sp_spaceused is used to return the table-space usage for each table in the @AWTables table
variable.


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



name             rows     reserved data       index_size unused
--------------   ----     -------- -------    ---------- ------
AWBuildVersion   1        16 KB    8 KB       8 KB       0 KB


name             rows     reserved data       index_size unused
--------------   ----     -------- -------    ---------- ------
DatabaseLog      1597     6656 KB  6544 KB    56 KB      56 KB
...

Chapter 2 ■ Elementary Programming

====================================================
EXPECTED RESULT
====================================================
Confirm the outcome described by the exercise.
Do not assume example output matches your environment.

====================================================
KEY CONCEPTS
====================================================
Review the T-SQL constructs used in the reference.

====================================================
VALIDATION
====================================================
Pending execution in SSMS.
Do not mark as completed before testing.
====================================================
*/
