/*
============================================================
Chapter 16: Creating an Index on a Filegroup
Exercise 15: Creating an Index on a Filegroup
============================================================
Objective:
You have been tasked with creating indexes in a filegroup other than that containing the tables and data.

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
Use master;
GO
ALTER DATABASE AdventureWorks2014
  ADD FILEGROUP FG2;

Use AdventureWorks2014;
GO
ALTER DATABASE AdventureWorks2014
  ADD FILE
--Please ensure the Apress directory exists or change the path in the FILENAME statement
  ( NAME = AW2,FILENAME = 'c:\Apress\aw2.ndf',SIZE = 1MB )
  TO FILEGROUP FG2;

Use AdventureWorks2014;
GO
CREATE INDEX NI_ProductPhoto_ThumnailPhotoFileName
  ON Production.ProductPhoto (ThumbnailPhotoFileName)
  ON [FG2];

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Creating an Index on a Filegroup
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
