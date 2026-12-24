/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 07: Listing the Available Tables
====================================================

Objective:
List available tables and views in a database.

Environment:
SQL Server 2022 Express Edition
Database: AdventureWorks2014

Author: Anne WOKAM
Status: Pending validation
====================================================
*/

USE AdventureWorks2014;
GO

-- Step 1: List tables and views using INFORMATION_SCHEMA

SELECT
    TABLE_NAME,
    TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'HumanResources';
GO

-- Step 2: List tables using the system catalog

SELECT
    name AS TableName
FROM sys.tables
WHERE SCHEMA_NAME(schema_id) = 'HumanResources';
GO

/*
KEY CONCEPTS:

INFORMATION_SCHEMA.TABLES:
Provides metadata about tables and views.

sys.tables:
Contains metadata about user-defined tables.

SCHEMA_NAME():
Returns the schema name associated with an ID.

VALIDATION:
Pending execution in SSMS.
*/
