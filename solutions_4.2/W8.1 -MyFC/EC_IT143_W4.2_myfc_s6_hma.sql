


-- Q: What is the total salary per player?

-- A: Let's look at the tblPlayerFact table and find out...

-- 1) Reload data
TRUNCATE TABLE dbo.t_myfc_player_salary;

INSERT INTO dbo.t_myfc_player_salary
       SELECT   v.pl_id
              , v.total_salary
         FROM   dbo.v_myfc_player_salary_load AS v;

-- 2) Review results
SELECT t.*
  FROM dbo.t_myfc_player_salary AS t;