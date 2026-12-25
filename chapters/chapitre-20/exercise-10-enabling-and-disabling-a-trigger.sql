/*
============================================================
Chapter 20: Enabling and Disabling a Trigger
Exercise 10: Enabling and Disabling a Trigger
============================================================
Objective:
You have a trigger defined for a table that you would like to disable temporarily, but you still want to keep the definition in the database so that you can easily reenable the trigger.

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

CREATE TRIGGER HumanResources.trg_Department ON HumanResources.Department
       AFTER INSERT
AS
       PRINT 'The trg_Department trigger was fired' ;
GO

USE AdventureWorks2014;
GO

INSERT  HumanResources.Department
        (Name,
         GroupName)
VALUES  ('Construction',
         'Building Services');

USE AdventureWorks2014;
GO

INSERT  HumanResources.Department
        (Name, GroupName)
VALUES  ('Cleaning', 'Building Services');

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Enabling and Disabling a Trigger
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
