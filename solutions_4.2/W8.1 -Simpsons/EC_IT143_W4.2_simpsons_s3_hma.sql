

-- Q: What is the total amount spent per card member?

-- A: Let's look at the Planet_Express table and find out...

SELECT   p.Card_Member
       , SUM(p.Amount)  AS total_spent
  FROM   dbo.Planet_Express  AS p
 GROUP BY p.Card_Member
 ORDER BY total_spent DESC;

