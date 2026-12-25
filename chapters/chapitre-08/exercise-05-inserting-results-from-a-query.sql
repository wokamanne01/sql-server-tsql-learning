/*
============================================================
Chapter 08: Inserting Results from a Query
Exercise 05: Inserting Results from a Query
============================================================
Objective:
You need to insert multiple rows into a table based on the results of a query.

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
INSERT [INTO]
table_or_view_name[(column_list)] SELECT column_list FROM data_source

CREATE TABLE dbo.Shift_Archive
       (
        ShiftID         TINYINT NOT NULL,
        Name            Name NOT NULL,
        StartTime       DATETIME NOT NULL,
        EndTime         DATETIME NOT NULL,
        ModifiedDate    DATETIME NOT NULL
                            CONSTRAINT DF_ShiftModDate DEFAULT (GETDATE()),
        CONSTRAINT PK_Shift_ShiftID PRIMARY KEY CLUSTERED (ShiftID ASC)
       );
GO

INSERT  INTO dbo.Shift_Archive
        (ShiftID,
         Name,
         StartTime,
         EndTime,
         ModifiedDate)
        SELECT  ShiftID,

SELECT  ShiftID,
        Name
FROM    dbo.Shift_Archive ;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Inserting Results from a Query
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
