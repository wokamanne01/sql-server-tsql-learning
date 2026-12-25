/*
============================================================
Chapter 06: Converting Columns into Rows
Exercise 10: Converting Columns into Rows
============================================================
Objective:
You have a table that has multiple columns for various phone numbers. You want to normalize this data by converting the columns into rows.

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
IF OBJECT_ID('tempdb.dbo.#Contact') IS NOT NULL DROP TABLE #Contact;
CREATE TABLE #Contact
       (
        EmployeeID INT NOT NULL,
        PhoneNumber1 BIGINT,
        PhoneNumber2 BIGINT,
        PhoneNumber3 BIGINT
       )
GO

INSERT  #Contact
        (EmployeeID, PhoneNumber1, PhoneNumber2, PhoneNumber3)
VALUES  (1, 2718353881, 3385531980, 5324571342),
        (2, 6007163571, 6875099415, 7756620787),
        (3, 9439250939, NULL, NULL);

SELECT  EmployeeID,
        PhoneType,
        PhoneValue
FROM    #Contact c
UNPIVOT
(
 PhoneValue
 FOR PhoneType IN ([PhoneNumber1], [PhoneNumber2], [PhoneNumber3])
)  AS p;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Converting Columns into Rows
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
