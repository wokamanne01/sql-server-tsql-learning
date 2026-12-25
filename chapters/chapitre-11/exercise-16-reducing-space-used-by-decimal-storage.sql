/*
============================================================
Chapter 11: Reducing Space Used by Decimal Storage
Exercise 16: Reducing Space Used by Decimal Storage
============================================================
Objective:
You have very large tables with a great many decimal columns holding values notably smaller than their precisions allow. You want to reduce the amount of space to better reflect the actual values stored rather than the possible maximums. ■■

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
EXEC sp_db_vardecimal_storage_format 'AdventureWorks2012', 'ON'

EXEC sys.sp_estimated_rowsize_reduction_for_vardecimal 'Production.BillOfMaterials'

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Reducing Space Used by Decimal Storage
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
