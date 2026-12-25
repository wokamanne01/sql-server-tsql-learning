/*
============================================================
Chapter 18: Replacing a View with a Function
Exercise 08: Replacing a View with a Function
============================================================
Objective:
You have a view in your database that you need to parameterize.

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
Use AdventureWorks2014;
GO
CREATE FUNCTION dbo.udf_SEL_SalesQuota ( @BusinessEntityID int, @ShowHistory bit )
RETURNS @SalesQuota TABLE (BusinessEntityID int, QuotaDate datetime, SalesQuota money)

IF @ShowHistory = 1
BEGIN
INSERT Into @SalesQuota(BusinessEntityID, QuotaDate, SalesQuota)
      SELECT BusinessEntityID, QuotaDate, SalesQuota
      FROM Sales.SalesPersonQuotaHistory
      WHERE BusinessEntityID = @BusinessEntityID;
END
RETURN
END
GO

Use AdventureWorks2014;
GO

SELECT BusinessEntityID, QuotaDate, SalesQuota
      FROM dbo.udf_SEL_SalesQuota (275,0);

Use AdventureWorks2014;
GO

SELECT BusinessEntityID, QuotaDate, SalesQuota
      FROM dbo.udf_SEL_SalesQuota (275,1);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Replacing a View with a Function
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
