/*
============================================================
Chapter 22: Checking the Validity of a Plan Guide
Exercise 12: Checking the Validity of a Plan Guide
============================================================
Objective:
You want to confirm that existing plan guides are still valid after having made significant object changes in the database.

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
USE AdventureWorks2014;
GO
SELECT pg.plan_guide_id, pg.name, v.msgnum,
v.severity, v.state, v.message
FROM sys.plan_guides pg
CROSS APPLY sys.fn_validate_plan_guide(pg.plan_guide_id) v;

If this query returns no rows, it means there are no errors with existing plan guides. If rows are
generated, you will need to recreate a valid plan guide based on the changed circumstances.

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Checking the Validity of a Plan Guide
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
