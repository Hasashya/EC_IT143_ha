
-- Q: What is the total salary per player?

-- A: Let's look at the tblPlayerFact table and find out...

SELECT   v.pl_id
       , v.total_salary
  INTO   dbo.t_myfc_player_salary
  FROM   dbo.v_myfc_player_salary_load AS v;