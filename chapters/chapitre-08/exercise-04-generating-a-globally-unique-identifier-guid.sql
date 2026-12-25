/*
============================================================
Chapter 08: Generating a Globally Unique Identifier (GUID)
Exercise 04: Generating a Globally Unique Identifier (GUID)
============================================================
Objective:
A column in your table is defined with the type UNIQUEIDENTIFIER. You need to insert a new row into the table and generate a new GUID for the row you are inserting. ■■Note For further information regarding the UniqueIdentifier data type, pl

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
INSERT  Purchasing.ShipMethod
        (Name,
         ShipBase,
         ShipRate,
         rowguid)
VALUES  ('MIDDLETON CARGO TS1',
         8.99,
         1.22,
         NEWID()) ;

SELECT  rowguid,
        Name
FROM    Purchasing.ShipMethod
WHERE   Name = 'MIDDLETON CARGO TS1';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Generating a Globally Unique Identifier (GUID)
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
