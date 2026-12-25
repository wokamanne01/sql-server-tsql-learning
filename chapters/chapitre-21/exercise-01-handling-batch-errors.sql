/*
============================================================
Chapter 21: Handling Batch Errors
Exercise 01: Handling Batch Errors
============================================================
Objective:
You have a script containing numerous Data Definition Language (DDL) and Data Manipulation Language (DML) statements that completely fail to run. You need to ensure that if part of the script fails due to an error the remaining script will 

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
USE master;
GO

IF EXISTS(SELECT 1/0 FROM sys.databases WHERE name = 'Errors')
BEGIN
        DROP DATABASE Errors;
        CREATE DATABASE Errors;
END
ELSE
BEGIN
        CREATE DATABASE Errors;
END

USE Errors;
GO

CREATE TABLE Works(
number  INT);

INSERT INTO Works
VALUES(1),
        ('A'),
        (3);

SELECT *
FROM Works;

USE master;
GO

IF EXISTS(SELECT 1/0 FROM sys.databases WHERE name = 'Errors')
BEGIN
        DROP DATABASE Errors;
        CREATE DATABASE Errors;
END
ELSE
BEGIN
        CREATE DATABASE Errors;
END
GO

USE Errors;
GO

CREATE TABLE Works(number INT);
GO

INSERT INTO Works
VALUES(1),
        ('A'),
        (3);
GO

INSERT INTO Works
VALUES(1),
        (2),
        (3);
GO

SELECT *
FROM Works;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Handling Batch Errors
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
