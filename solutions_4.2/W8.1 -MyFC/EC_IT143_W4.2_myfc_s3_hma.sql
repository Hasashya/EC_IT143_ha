
-- Q: What is the total salary per player?

-- A: Let's look at the tblPlayerFact table and find out...

SELECT   f.pl_id
       , SUM(f.mtd_salary)  AS total_salary
  FROM   dbo.tblPlayerFact  AS f
 GROUP BY f.pl_id
 ORDER BY total_salary DESC;