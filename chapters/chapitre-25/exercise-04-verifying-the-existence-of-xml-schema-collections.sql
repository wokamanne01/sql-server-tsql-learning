/*
============================================================
Chapter 25: Verifying the Existence of XML Schema Collections
Exercise 04: Verifying the Existence of XML Schema Collections
============================================================
Objective:
You need to determine which XML schema collections exist on a database.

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
SELECT  SCHEMA_NAME(schema_id) AS SchemaName, name
FROM    sys.XML_schema_collections
ORDER BY create_date;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Verifying the Existence of XML Schema Collections
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
