/*
============================================================
Chapter 25: Creating an XML Column
Exercise 01: Creating an XML Column
============================================================
Objective:
You want to store an XML document in your database. Chapter 25 ■ XML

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
USE tempdb;
CREATE TABLE dbo.Book
        (
         BookID INT IDENTITY CONSTRAINT PK_Book PRIMARY KEY,
         ISBNNBR CHAR(13) NOT NULL,
         BookNM VARCHAR(250) NOT NULL,
         AuthorID INT NOT NULL,
         ChapterDesc XML NULL
        );
GO

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating an XML Column
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
