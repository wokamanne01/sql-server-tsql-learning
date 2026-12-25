/*
============================================================
Chapter 03: Joining Tables on Nullable Columns
Exercise 08: Joining Tables on Nullable Columns
============================================================
Objective:
You need to join two tables but have NULL values in one or both sides of the join. Chapter 3 ■ Working with NULLS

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
CREATE TABLE dbo.Test1
       (
        TestValue NVARCHAR(10) NULL
       );
CREATE TABLE dbo.Test2
       (
        TestValue NVARCHAR(10) NULL
       ) ;
GO

INSERT  INTO dbo.Test1
VALUES  ('apples'),
        ('oranges'),
        (NULL),
        (NULL) ;

INSERT  INTO dbo.Test2
VALUES  (NULL),
        ('oranges'),
        ('grapes'),
        (NULL) ;
GO

If an inner join is attempted on these tables, like so:

SELECT  t1.TestValue,
        t2.TestValue
FROM    dbo.Test1 t1
        INNER JOIN dbo.Test2 t2
            ON t1.TestValue = t2.TestValue ;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Joining Tables on Nullable Columns
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
