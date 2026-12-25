/*
============================================================
Chapter 20: Controlling Recursion
Exercise 12: Controlling Recursion
============================================================
Objective:
You have a table in which a data modification causes a trigger to execute and update the table on which that trigger is defined.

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
-- Allow recursion
ALTER DATABASE AdventureWorks2014
SET RECURSIVE_TRIGGERS ON ;

-- View the db setting
SELECT  is_recursive_triggers_on
FROM    sys.databases
WHERE   name = 'AdventureWorks2014' ;

-- Prevents recursion
ALTER DATABASE AdventureWorks2014
SET RECURSIVE_TRIGGERS OFF ;

-- View the db setting
SELECT  is_recursive_triggers_on
FROM    sys.databases
WHERE   name = 'AdventureWorks2014';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Controlling Recursion
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
