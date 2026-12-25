/*
============================================================
Chapter 16: Sorting in Tempdb
Exercise 09: Sorting in Tempdb
============================================================
Objective:
You need to mitigate the length of time it takes to create indexes as well as minimize the potential for file- growth operations in the user database.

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
If index creation times are taking too long for what you expect, you can try to use the index option SORT_IN_
TEMPDB to improve index build performance (for larger tables). This option pushes the intermediate index
build results to the tempdb database instead of using the user database where the index is housed.
    In this recipe, I will show you how to push index creation processing to the tempdb system database.
This database is used to manage user connections, temporary tables, temporary stored procedures, or
temporary work tables needed to process queries on the SQL Server instance. Depending on the database
activity on your SQL Server instance, you can sometimes reap performance benefits by isolating the tempdb
database on its own disk array, separate from other databases.
    The syntax for this option, which can be used with both CREATE INDEX and ALTER INDEX, is as follows:

WITH (SORT_IN_TEMPDB = { ON | OFF })

USE AdventureWorks2014;
GO
CREATE NONCLUSTERED INDEX NI_Address_PostalCode
  ON Person.Address (PostalCode)
  WITH (SORT_IN_TEMPDB = ON);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Sorting in Tempdb
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
