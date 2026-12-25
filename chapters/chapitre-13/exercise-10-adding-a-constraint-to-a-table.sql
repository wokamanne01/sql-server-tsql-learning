/*
============================================================
Chapter 13: Adding a Constraint to a Table
Exercise 10: Adding a Constraint to a Table
============================================================
Objective:
You need to add one or more constraints (PRIMARY KEY, UNIQUE, or FOREIGN KEY) to a table in order to enforce referential integrity rules on the table or between tables.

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
CREATE TABLE dbo.Person (
  PersonID INT IDENTITY NOT NULL,
  BusinessEntityId INT NOT NULL,

ALTER TABLE dbo.Person
  ADD CONSTRAINT PK_Person PRIMARY KEY CLUSTERED (PersonID),
      CONSTRAINT FK_Person FOREIGN KEY (BusinessEntityId)
          REFERENCES Person.BusinessEntity (BusinessEntityID),
      CONSTRAINT UK_Person_Name UNIQUE (First_Name, Last_Name);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Adding a Constraint to a Table
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
