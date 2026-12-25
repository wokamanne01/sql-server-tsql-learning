/*
============================================================
Chapter 08: Specifying Default Values
Exercise 02: Specifying Default Values
============================================================
Objective:
You need to insert one row into a table, and you want to use a table’s default values for some columns.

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
INSERT  Production.Location
        (Name,
         CostRate,
         Availability,
         ModifiedDate)
VALUES  ('Wheel Storage 2',
         11.25,
         80.00,
         '4/1/2012') ;

INSERT  Production.Location
        (Name,
         CostRate,
         Availability,
         ModifiedDate)
VALUES  ('Wheel Storage 3',
         11.25,
         80.00,
         DEFAULT) ;

INSERT  INTO Person.Address
        (AddressLine1,
         AddressLine2,
         City,
         StateProvinceID,
         PostalCode)
VALUES  ('15 Wake Robin Rd',
         DEFAULT,
         'Sudbury',
         30,
         '01776') ;

If each column in the table uses defaults for all columns, you can perform an INSERT that inserts a row
using only the defaults for each column by including the DEFAULT VALUES option. For example, the following
table has default values for all of its columns:

CREATE TABLE #ExampleTable
(
    RowID       INTEGER IDENTITY,
    RowColID    UNIQUEIDENTIFIER DEFAULT NEWID(),
    RowDate     DATETIME DEFAULT GETDATE()
);

INSERT INTO #ExampleTable DEFAULT VALUES;

SELECT * FROM #ExampleTable;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Specifying Default Values
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
