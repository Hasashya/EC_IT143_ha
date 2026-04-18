
-- Q: What is the total amount spent per card member?

-- A: Let's look at the Planet_Express table and find out...

-- 1) Reload data
TRUNCATE TABLE dbo.t_simpsons_member_spend;

INSERT INTO dbo.t_simpsons_member_spend
       SELECT   v.Card_Member
              , v.total_spent
         FROM   dbo.v_simpsons_member_spend_load AS v;

-- 2) Review results
SELECT t.*
  FROM dbo.t_simpsons_member_spend AS t;
