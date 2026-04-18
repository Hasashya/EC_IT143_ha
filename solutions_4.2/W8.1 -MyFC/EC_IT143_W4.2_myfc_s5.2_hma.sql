

-- Q: What is the total salary per player?

-- A: Let's look at the tblPlayerFact table and find out...

DROP TABLE IF EXISTS dbo.t_myfc_player_salary;
GO

CREATE TABLE dbo.t_myfc_player_salary
(
     pl_id          INT              NOT NULL,
     total_salary   DECIMAL(18, 2)   NOT NULL
                                     DEFAULT 0,
     CONSTRAINT PK_t_myfc_player_salary PRIMARY KEY CLUSTERED
     (pl_id ASC)
);
GO