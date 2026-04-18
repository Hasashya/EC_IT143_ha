



-- Q: What is the total amount spent per card member?

-- A: Let's look at the Planet_Express table and find out...

SELECT   v.Card_Member
       , v.total_spent
  INTO   dbo.t_simpsons_member_spend
  FROM   dbo.v_simpsons_member_spend_load AS v;
