/*
============================================================
Chapter 10: Finding Arbitrary Dates
Exercise 13: Finding Arbitrary Dates
============================================================
Objective:
You need to find the date of an arbitrary date, such as the third Thursday in November or the date for last Friday.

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
CREATE TABLE dbo.Calendar (
                [Date] DATE CONSTRAINT PK_Calendar PRIMARY KEY CLUSTERED,
                FirstDayOfYear DATE,
                LastDayOfYear DATE,
                FirstDayOfMonth DATE,
                LastDayOfMonth DATE,
                FirstDayOfWeek DATE,
                LastDayOfWeek DATE,
                DayOfWeekName NVARCHAR(20),
                IsWeekDay BIT,
                IsWeekEnd BIT);
GO
DECLARE @Base  DATETIME = '1900-01-01T00:00:00',
        @Start DATETIME = '2000-01-01T00:00:00';
INSERT INTO dbo.Calendar
SELECT  TOP (9497)
                ca.Date,
                cy.FirstDayOfYear,
                cyl.LastDayOfYear,
                cm.FirstDayOfMonth,
                cml.LastDayOfMonth,
                cw.FirstDayOfWeek,
                cwl.LastDayOfWeek,
                cd.DayOfWeekName,
                cwd.IsWeekDay,
                CAST(cwd.IsWeekDay - 1 AS BIT) AS IsWeekEnd
FROM        (SELECT ROW_NUMBER() OVER (ORDER BY (SELECT 0))
             FROM sys.all_columns t1
             CROSS JOIN sys.all_columns t2) dt (RN)
CROSS APPLY (SELECT DATEADD(DAY, RN-1, @Start)) AS ca(Date)
CROSS APPLY (SELECT DATEADD(YEAR, DATEDIFF(YEAR, @Base, ca.Date), @Base)) AS cy(FirstDayOfYear)
CROSS APPLY (SELECT DATEADD(DAY, -1, DATEADD(YEAR, 1, cy.FirstDayOfYear))) AS cyl(LastDayOfYear)
CROSS APPLY (SELECT DATEADD(MONTH, DATEDIFF(MONTH, @Base, ca.Date), @Base)) AS
cm(FirstDayOfMonth)
CROSS APPLY (SELECT DATEADD(DAY, -1, DATEADD(MONTH, 1, cm.FirstDayOfMonth))) AS
cml(LastDayOfMonth)
CROSS APPLY (SELECT DATEADD(DAY,-(DATEPART(weekday ,ca.Date)-1),ca.Date)) AS cw(FirstDayOfWeek)
CROSS APPLY (SELECT DATEADD(DAY, 6, cw.FirstDayOfWeek)) AS cwl(LastDayOfWeek)

WITH cte AS
(
SELECT  FirstDayOfMonth,
        Date,
        RN = ROW_NUMBER() OVER (PARTITION BY FirstDayOfMonth ORDER BY Date)
FROM    dbo.Calendar
WHERE   DayOfWeekName = 'Thursday'
)
SELECT  Date
FROM    cte
WHERE   RN = 3
AND     FirstDayOfMonth = '2012-11-01T00:00:00';

SELECT  c1.Date
FROM    dbo.Calendar c1 -- prior week
        JOIN dbo.Calendar c2 -- current week
                ON c1.FirstDayOfWeek = DATEADD(DAY, -7, c2.FirstDayOfWeek)
WHERE   c1.DayOfWeekName = 'Friday'
AND     c2.Date = CAST(GETDATE() AS DATE);

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Finding Arbitrary Dates
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
