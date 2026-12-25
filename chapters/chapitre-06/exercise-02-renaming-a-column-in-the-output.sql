/*
============================================================
Chapter 06: Renaming a Column in the Output
Exercise 02: Renaming a Column in the Output
============================================================
Objective:
Your query has a column that is the result of a function, and you need to assign the column a name. Or, your query joins multiple tables together, and you are returning columns from multiple tables, and each column has the same name. Chapte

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
SELECT ss.name AS SchemaName,
       TableName = st.name,
       st.object_id ObjectId
FROM   sys.schemas AS ss
       JOIN sys.tables st
       ON ss.schema_id = st.schema_id
ORDER BY SchemaName, TableName;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Renaming a Column in the Output
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
