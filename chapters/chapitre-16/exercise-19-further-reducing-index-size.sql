/*
============================================================
Chapter 16: Further Reducing Index Size
Exercise 19: Further Reducing Index Size
============================================================
Objective:
You have some very large tables. You need to reduce the size of the table while improving performance.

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
IF EXISTS (Select 1/0 from sys.objects where name = 'TerminationReason' and SCHEMA_
NAME(schema_id) = 'HumanResources')
BEGIN
       DROP TABLE HumanResources.TerminationReason;
END

CREATE TABLE HumanResources.TerminationReason(
  TerminationReasonID smallint IDENTITY(1,1) NOT NULL,
  TerminationReason varchar(50) NOT NULL,
  DepartmentID smallint NOT NULL,
  INDEX NCI_TerminationReason_DepartmentID NONCLUSTERED (DepartmentID)
       );
GO

DROP INDEX NCI_TerminationReason_DepartmentID ON HumanResources.TerminationReason;
GO

With the table in place and the index on that table dropped, I can now create the clustered columnstore
index:

CREATE CLUSTERED COLUMNSTORE INDEX PK_TerminationReason ON HumanResources.TerminationReason;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Further Reducing Index Size
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
