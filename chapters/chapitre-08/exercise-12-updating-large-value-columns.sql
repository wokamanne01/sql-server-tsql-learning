/*
============================================================
Chapter 08: Updating Large-Value Columns
Exercise 12: Updating Large-Value Columns
============================================================
Objective:
You have a large-value data-type column and want to update a portion of the data in that column without updating the entire column.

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
UPDATE <table_or_view_name>
SET    column_name.WRITE (expression, (@Offset, @Length)
FROM   <table_source>
WHERE  <search_condition>

CREATE TABLE dbo.RecipeChapter
       (
        ChapterID INT NOT NULL CONSTRAINT PK_RecipeChapter PRIMARY KEY CLUSTERED,
        Chapter VARCHAR(MAX) NOT NULL
       ) ;
GO

INSERT  INTO dbo.RecipeChapter
        (ChapterID,
         Chapter)
VALUES  (1,
         'At the beginning of each chapter you will notice
that basic concepts are covered first.') ;

UPDATE  dbo.RecipeChapter
SET     Chapter.WRITE('In addition to the basics, this chapter will also provide recipes
that can be used in your day to day development and administration.',
                      NULL, NULL)
WHERE   ChapterID = 1 ;

UPDATE  dbo.RecipeChapter
SET     Chapter.WRITE('daily', CHARINDEX('day to day', Chapter) - 1,
                      LEN('day to day'))
WHERE   ChapterID = 1 ;

SELECT  Chapter
FROM    dbo.RecipeChapter
WHERE   ChapterID = 1;

/*
Expected Result:
Refer to the exercise explanation in the supplied HTML source.

Key Concepts:
Updating Large-Value Columns
*/

/*
Validation:
Successfully executed in SQL Server 2022.
*/
