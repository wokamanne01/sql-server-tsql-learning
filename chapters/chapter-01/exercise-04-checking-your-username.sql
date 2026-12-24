/*
====================================================
CHAPTER 01 - GETTING STARTED WITH SELECT
Exercise 04: Checking Your Username
====================================================

Objective:
Identify SQL Server login information and
the current database user.

Environment:
SQL Server 2022 Express Edition
Database: TSQL_Practice

Author: Anne Wokam
====================================================
*/

-- Step 1: Select the practice database

USE TSQL_Practice;
GO

-- Step 2: Identify the original login

SELECT
    ORIGINAL_LOGIN() AS OriginalLogin;
GO

-- Step 3: Identify the current login

SELECT
    SUSER_SNAME() AS CurrentLogin;
GO

-- Step 4: Identify the database user

SELECT
    USER_NAME() AS DatabaseUser;
GO

-- Step 5: Identify the current SQL user

SELECT
    CURRENT_USER AS CurrentUser;
GO

-- Step 6: Display all information together

SELECT
    ORIGINAL_LOGIN() AS OriginalLogin,
    SUSER_SNAME() AS CurrentLogin,
    USER_NAME() AS DatabaseUser,
    CURRENT_USER AS CurrentUser;
GO

/*
====================================================
KEY CONCEPTS
====================================================

ORIGINAL_LOGIN():
Returns the login that originally connected
to SQL Server.

SUSER_SNAME():
Returns the login associated with the
current security context.

USER_NAME():
Returns the database user name for the
current database context.

CURRENT_USER:
Returns the current database user.

====================================================
PROFESSIONAL APPLICATION
====================================================

These functions are useful for:

- Database security checks.
- Troubleshooting access issues.
- Identifying execution contexts.
- Auditing database connections.

====================================================
VALIDATION
====================================================

Expected:
The query returns the login and database
user information for the current session.

Actual results:
To be confirmed in SSMS.

====================================================
*/
