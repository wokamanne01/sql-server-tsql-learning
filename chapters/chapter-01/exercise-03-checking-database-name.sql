/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 03: Checking the Database Name
====================================================

Objective:
Identify the current database and understand
how to switch between databases in SQL Server.

Environment:
SQL Server 2022 Express Edition
Database: TSQL_Practice

Author: Anne Wokam
====================================================
*/

-- Step 1: Check the current database
SELECT DB_NAME() AS CurrentDatabase;
GO

-- Step 2: Switch to the master database
USE master;
GO

-- Verify the current database
SELECT DB_NAME() AS CurrentDatabase;
GO

-- Step 3: Switch back to the practice database
USE TSQL_Practice;
GO

-- Verify the current database
SELECT DB_NAME() AS CurrentDatabase;
GO

/*
====================================================
EXPECTED RESULTS
====================================================

Step 1: TSQL_Practice
Step 2: master
Step 3: TSQL_Practice

====================================================
KEY CONCEPTS
====================================================

DB_NAME():
Returns the name of the current database.

USE:
Changes the current database context.

GO:
Separates SQL batches in SSMS.

====================================================
PROFESSIONAL BEST PRACTICE
====================================================

Always verify the database context before
executing sensitive SQL operations.

Example:

IF DB_NAME() <> 'TSQL_Practice'
BEGIN
    THROW 50001, 'Incorrect database context.', 1;
END;

====================================================
*/
