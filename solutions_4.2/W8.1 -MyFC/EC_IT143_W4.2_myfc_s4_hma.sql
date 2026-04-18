
-- Q: What is the total salary per player?

-- A: Let's look at the tblPlayerFact table and find out...

DROP VIEW IF EXISTS dbo.v_myfc_player_salary_load;
GO

CREATE VIEW dbo.v_myfc_player_salary_load

AS

/***********************************************************************
NAME:     dbo.v_myfc_player_salary_load
PURPOSE:  Create the MyFC Player Salary - Load view

MODIFICATION LOG:
Ver    Date          Author     Description
-----  -----------   ---------  ----------------------------------------
1.0    04/18/2026    HMA        1. Built this script for EC IT143

RUNTIME: 1s

NOTES:
This script exists to help me learn step 4 of 8 in the
Answer Focused Approach for T-SQL Data Manipulation.
Data source: MyFC tblPlayerFact table.
************************************************************************/

SELECT   f.pl_id
       , SUM(f.mtd_salary)  AS total_salary
  FROM   dbo.tblPlayerFact  AS f
 GROUP BY f.pl_id;
GO