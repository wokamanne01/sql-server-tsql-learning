/*
CHAPTER 02 - EXERCISE 10: Repeatedly Executing a Section of Code
Author: Anne WOKAM
Status: PENDING VALIDATION - DO NOT RUN UNREVIEWED

OBJECTIVE / PROBLEM (from supplied learning guide):
You want to repeatedly execute a section of code until a condition is no longer true.

REFERENCE MATERIAL (unverified, may include outputs or non-SQL text):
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

NEXT STEPS:
1. Identify prerequisites, objects, and expected effects.
2. Extract and adapt the SQL statement(s) from reference material.
3. Verify syntax and permissions on SQL Server 2022 Express.
4. Execute in a safe test database and record actual results.
5. Update Status to VALIDATED only after testing.
*/
