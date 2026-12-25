/*
============================================================
Chapter 16: Creating a Table Index
Exercise 01: Creating a Table Index
============================================================
Objective:
You have a table that has been created without any indexes. You need to create indexes on this table.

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
CREATE [ UNIQUE ] [ CLUSTERED | NONCLUSTERED ] INDEX index_name
ON {
[ database_name. [ schema_name ] . | schema_name. ] table_or_view_name}
( column [ ASC | DESC ] [ ,...n ] )

USE AdventureWorks2014;
GO
IF NOT EXISTS (Select 1/0 from sys.objects where name = 'TerminationReason' and
SCHEMA_NAME(schema_id) = 'HumanResources')
BEGIN
CREATE TABLE HumanResources.TerminationReason(

USE AdventureWorks2014;
GO
ALTER TABLE HumanResources.TerminationReason
ADD CONSTRAINT PK_TerminationReason PRIMARY KEY CLUSTERED (TerminationReasonID);

USE AdventureWorks2014;
GO
CREATE NONCLUSTERED INDEX NCI_TerminationReason_DepartmentID ON HumanResources.
TerminationReason (DepartmentID);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating a Table Index
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
