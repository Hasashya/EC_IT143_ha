-- Q: What is the total amount spent per card member?

-- A: Let's look at the Planet_Express table and find out...

CREATE PROCEDURE dbo.usp_simpsons_member_spend_load
AS

/***********************************************************************
NAME:     dbo.usp_simpsons_member_spend_load
PURPOSE:  Simpsons Member Spend - Load stored procedure

MODIFICATION LOG:
Ver    Date          Author     Description
-----  -----------   ---------  ----------------------------------------
1.0    04/18/2026    HMA        1. Built this script for EC IT143

RUNTIME: 1s

NOTES:
This script exists to help me learn step 7 of 8 in the
Answer Focused Approach for T-SQL Data Manipulation.
Data source: Simpsons Planet_Express table.
************************************************************************/

BEGIN
     -- 1) Reload data
     TRUNCATE TABLE dbo.t_simpsons_member_spend;

     INSERT INTO dbo.t_simpsons_member_spend
            SELECT   v.Card_Member
                   , v.total_spent
              FROM   dbo.v_simpsons_member_spend_load AS v;

     -- 2) Review results
     SELECT t.*
       FROM dbo.t_simpsons_member_spend AS t;

END;
GO