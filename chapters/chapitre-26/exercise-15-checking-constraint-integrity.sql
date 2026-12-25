/*
============================================================
Chapter 26: Checking Constraint Integrity
Exercise 15: Checking Constraint Integrity
============================================================
Objective:
You want to check a specific table or constraint for any violations in CHECK or FOREIGN KEY constraints.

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
SELECT  definition
FROM    sys.check_constraints
WHERE   name = 'CK_WorkOrder_EndDate';
GO

-- Disable the constraint
ALTER TABLE Production.WorkOrder NOCHECK CONSTRAINT CK_WorkOrder_EndDate;
GO
-- Set an EndDate to earlier than a StartDate to violate the constraint
UPDATE Production.WorkOrder
SET EndDate = '2001-01-01T00:00:00'
WHERE WorkOrderID = 1;
GO
-- Enable the constraint
ALTER TABLE Production.WorkOrder CHECK CONSTRAINT CK_WorkOrder_EndDate;
GO
DBCC CHECKCONSTRAINTS ('Production.WorkOrder');
GO

DBCC execution completed. If DBCC printed error messages, contact your system administrator.

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Checking Constraint Integrity
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
