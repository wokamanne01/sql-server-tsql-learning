/*
============================================================
Chapter 18: Dropping User-Defined Types
Exercise 13: Dropping User-Defined Types
============================================================
Objective:
You suspect there are unused user-defined types within your database. You would like to remove these types from the database.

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
DROP TYPE [ schema_name. ] type_name

Use AdventureWorks2014;
GO
ALTER TABLE dbo.InventoryAccount
ALTER COLUMN InventoryAccountNBR char(14);
GO
ALTER TABLE dbo.CustomerAccount
ALTER COLUMN CustomerAccountNBR char(14);
GO

ALTER PROCEDURE dbo.usp_SEL_CustomerAccount
@CustomerAccountNBR char(14)

SELECT CustomerAccountID, CustomerID, CustomerAccountNBR
FROM dbo.CustomerAccount
WHERE CustomerAccountNBR = @CustomerAccountNBR;
GO

With the referencing objects now converted, it is OK to go ahead and drop the type:

Use AdventureWorks2014;
GO
DROP TYPE dbo.AccountNBR;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Dropping User-Defined Types
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
