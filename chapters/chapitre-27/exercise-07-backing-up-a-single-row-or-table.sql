/*
============================================================
Chapter 27: Backing Up a Single Row or Table
Exercise 07: Backing Up a Single Row or Table
============================================================
Objective:
In preparation for a deployment, you have determined that it would be helpful to create a backup of a table that will undergo data or schema changes during the deployment.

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
Backup granularity within SQL Server starts with the database and then moves to the filegroup and finally
to the file. Unless a table resides on its own filegroup, the backup statement does not natively support this
functionality, but you can use several workarounds to meet this need.
    To back up a table, or even specific records from a table, one of the easiest solutions is to utilize the
SELECT...INTO statement. In this example we will perform a backup of the Person.Person table from the
AdventureWorks2014 database and store it in the AdventureWorks2014_Bak database. See the following:

USE master;
GO

IF EXISTS (SELECT * FROM sys.databases WHERE name = 'AdventureWorks2014_Bak')
BEGIN
DROP DATABASE AdventureWorks2014_Bak;
END
CREATE DATABASE AdventureWorks2014_Bak;
GO

USE AdventureWorks2014_Bak;
GO
CREATE SCHEMA Person
GO

SELECT BusinessEntityID,
         FirstName,
         MiddleName,
         LastName
INTO Person.Person
FROM AdventureWorks2014.Person.Person;
GO

SELECT TOP 6 *
FROM Person.Person
ORDER BY BusinessEntityID;
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Backing Up a Single Row or Table
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
