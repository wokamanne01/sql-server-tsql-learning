/*
============================================================
Chapter 22: Applying Hints Without Modifying a SQL Statement
Exercise 10: Applying Hints Without Modifying a SQL Statement
============================================================
Objective:
You are experiencing performance issues in a database in which you are not permitted to make code changes.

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
If you are encountering issues with a database and/or queries that are not your own to change (in
shrink-wrapped software, for example), then your options become more limited. In the case of third-party
software, you are usually restricted to adding new indexes or archiving data from large tables. Making
changes to the vendor’s actual database objects or queries is most likely off-limits.
   SQL Server provides a solution to this common issue that uses plan guides. Plan guides allow you to
apply hints to a query without having to change the actual query text sent from the application.

DROP ALL               DROP ALL drops all plan guides from the database.

USE AdventureWorks2014;
GO
EXEC sp_executesql
N'SELECT v.Name ,a.City
FROM Purchasing.Vendor v
INNER JOIN [Person].BusinessEntityAddress bea
ON bea.BusinessEntityID = v.BusinessEntityID
INNER JOIN Person.Address a
ON a.AddressID = bea.AddressID';;

If, for example, I want SQL Server to use a different join method, but without having to change the
actual query sent by the application, I can enforce this change by creating a plan guide. The following plan
guide is created to apply a join hint to the query being sent from the application:

USE AdventureWorks2014;
GO
EXEC sp_create_plan_guide
@name = N'Vendor_Query_Loop_to_Merge',
@stmt =
N'SELECT v.Name ,a.City
FROM Purchasing.Vendor v
INNER JOIN [Person].BusinessEntityAddress bea
ON bea.BusinessEntityID = v.BusinessEntityID
INNER JOIN Person.Address a
ON a.AddressID = bea.AddressID',
@type = N'SQL', @module_or_batch = NULL, @params = NULL, @hints = N'OPTION (MERGE JOIN)';

USE AdventureWorks2014;
GO
SELECT name, is_disabled, scope_type_desc, hints
FROM sys.plan_guides;

USE AdventureWorks2014;
GO
EXEC sp_control_plan_guide N'DROP', N'Vendor_Query_Loop_to_Merge';

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Applying Hints Without Modifying a SQL Statement
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
