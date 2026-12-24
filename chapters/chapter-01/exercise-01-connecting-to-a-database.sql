/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 01: Connecting to a Database
====================================================

Objective:
Learn how to select a database in SQL Server
and verify the current database context.

Environment:
SQL Server 2022
Database: TSQL_Practice

Author: Anne Wokam
Status: Completed and validated
====================================================
*/

-- Step 1: Create the practice database if it does not exist

IF DB_ID(N'TSQL_Practice') IS NULL
BEGIN
    CREATE DATABASE TSQL_Practice;
END;
GO

-- Step 2: Select the practice database

USE TSQL_Practice;
GO

-- Step 3: Verify the current database

SELECT DB_NAME() AS CurrentDatabase;
GO

/*
Expected result:
CurrentDatabase
---------------
TSQL_Practice

Key concepts:
- CREATE DATABASE: Creates a database.
- USE: Changes the current database context.
- DB_NAME(): Returns the current database name.
- GO: Separates batches in SSMS.

Validation:
Successfully executed in SQL Server 2022.
*/
