/*
============================================================
Chapter 16: Enforcing Uniqueness on Non-key Columns
Exercise 02: Enforcing Uniqueness on Non-key Columns
============================================================
Objective:
You need to enforce uniqueness on a non-key column in a table.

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
CREATE UNIQUE NONCLUSTERED INDEX UNI_TerminationReason ON HumanResources.TerminationReason
(TerminationReason);

USE AdventureWorks2014;
GO
INSERT INTO HumanResources.TerminationReason (DepartmentID, TerminationReason)
  VALUES (1, 'Bad Engineering Skills')
  ,(2, 'Breaks Expensive Tools');

If I attempt to insert a row with a duplicate TerminationReason value, an error will be raised:

USE AdventureWorks2014;
GO
INSERT INTO HumanResources.TerminationReason (DepartmentID, TerminationReason)
       VALUES (2, 'Bad Engineering Skills');

USE AdventureWorks2014;
GO
SELECT TerminationReasonID, TerminationReason, DepartmentID
       FROM HumanResources.TerminationReason;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Enforcing Uniqueness on Non-key Columns
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
