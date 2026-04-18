
-- Q: What is the total salary per player?

-- A: Let's look at the tblPlayerFact table and find out...

CREATE PROCEDURE dbo.usp_myfc_player_salary_load

AS

/***********************************************************************
NAME:     dbo.usp_myfc_player_salary_load
PURPOSE:  MyFC Player Salary - Load stored procedure

MODIFICATION LOG:
Ver    Date          Author     Description
-----  -----------   ---------  ----------------------------------------
1.0    04/18/2026    HMA        1. Built this script for EC IT143

RUNTIME: 1s

NOTES:
This script exists to help me learn step 7 of 8 in the
Answer Focused Approach for T-SQL Data Manipulation.
Data source: MyFC tblPlayerFact table.
************************************************************************/

BEGIN

     -- 1) Reload data
     TRUNCATE TABLE dbo.t_myfc_player_salary;

     INSERT INTO dbo.t_myfc_player_salary
            SELECT   v.pl_id
                   , v.total_salary
              FROM   dbo.v_myfc_player_salary_load AS v;

     -- 2) Review results
     SELECT t.*
       FROM dbo.t_myfc_player_salary AS t;

END;
GO