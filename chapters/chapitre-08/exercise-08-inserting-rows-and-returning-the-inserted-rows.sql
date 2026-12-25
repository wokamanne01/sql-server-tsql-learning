/*
============================================================
Chapter 08: Inserting Rows and Returning the Inserted Rows
Exercise 08: Inserting Rows and Returning the Inserted Rows
============================================================
Objective:
You are inserting a row into a table, and that table contains some default or identity values. You want to return the resulting values to the calling application so as to update the user interface.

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
        (Name, ShipBase, ShipRate)
OUTPUT  INSERTED.ShipMethodID, INSERTED.Name,
        INSERTED.rowguid, INSERTED.ModifiedDate
VALUES  ('MIDDLETON CARGO TS11', 10, 10),
        ('MIDDLETON CARGO TS12', 10, 10),
        ('MIDDLETON CARGO TS13', 10, 10) ;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Inserting Rows and Returning the Inserted Rows
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
