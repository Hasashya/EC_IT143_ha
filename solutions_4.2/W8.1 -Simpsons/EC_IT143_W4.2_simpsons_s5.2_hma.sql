

-- Q: What is the total amount spent per card member?

-- A: Let's look at the Planet_Express table and find out...

DROP TABLE IF EXISTS dbo.t_simpsons_member_spend;
GO

CREATE TABLE dbo.t_simpsons_member_spend
(
     Card_Member    VARCHAR(50)      NOT NULL,
     total_spent    DECIMAL(18, 2)   NOT NULL
                                     DEFAULT 0,
     CONSTRAINT PK_t_simpsons_member_spend PRIMARY KEY CLUSTERED
     (Card_Member ASC)
);
GO