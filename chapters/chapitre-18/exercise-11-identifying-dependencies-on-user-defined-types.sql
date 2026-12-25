/*
============================================================
Chapter 18: Identifying Dependencies on User-Defined Types
Exercise 11: Identifying Dependencies on User-Defined Types
============================================================
Objective:
You want to list all of the columns and parameters that have a dependency on a user-defined data type within your database.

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
Use AdventureWorks2014;
GO
SELECT Table_Name = OBJECT_NAME(c.object_id) , Column_name = c.name
FROM sys.columns c
      INNER JOIN sys.types t
            ON c.user_type_id = t.user_type_id
WHERE t.name = 'AccountNBR';

Use AdventureWorks2014;
GO
/*
-- Now see which parameters reference the AccountNBR data type
*/
SELECT ProcFunc_Name = OBJECT_NAME(p.object_id) , Parameter_Name = p.name
FROM sys.parameters p
      INNER JOIN sys.types t
            ON p.user_type_id = t.user_type_id
WHERE t.name = 'AccountNBR';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Identifying Dependencies on User-Defined Types
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
