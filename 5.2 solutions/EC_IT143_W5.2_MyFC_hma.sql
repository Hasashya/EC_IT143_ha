/***********************************************************************
NAME:     EC_IT143_W5.2_MyFC_hma.sql
PURPOSE:  Answer four questions about a dataset

MODIFICATION LOG:
Ver    Date          Author              Description
-----  -----------   ---------           ----------------------------------------
1.0    04/18/2026    Hasashya M. Ali        1. Built this script for EC IT143

RUNTIME: 1s

NOTES:
This script answers four questions about the given community datasets.

************************************************************************/


-- Q1 Author: Hasashya Ali
-- Who are the highest paid players on each team, and what position do they play? I need to see player name, team,
-- position, and their total salary so I can evaluate whether our salary distribution aligns with player roles on the field.

SELECT
    td.t_id                          AS team_id,
    pd.pl_name                       AS player_name,
    pos.p_id                         AS position_id,
    SUM(pf.mtd_salary)               AS total_salary
FROM       dbo.tblPlayerFact    AS pf
JOIN       dbo.tblPlayerDim     AS pd
    ON     pf.pl_id             = pd.pl_id
JOIN       dbo.tblTeamDim       AS td
    ON     pd.t_id              = td.t_id
JOIN       dbo.tblPositionDim   AS pos
    ON     pd.p_id              = pos.p_id
GROUP BY
    td.t_id,
    pd.pl_name,
    pos.p_id
ORDER BY
    td.t_id,
    total_salary DESC;


-- Q2 Author: Hasashya Ali
-- What is the total monthly salary expense per team for the most recent month on record? I need to see the team name
-- and total salary so I can compare spending across teams and identify which teams are over or under budget.

SELECT
    td.t_id                          AS team_id,
    pf.as_of_date                    AS salary_month,
    SUM(pf.mtd_salary)               AS total_team_salary
FROM       dbo.tblPlayerFact    AS pf
JOIN       dbo.tblPlayerDim     AS pd
    ON     pf.pl_id             = pd.pl_id
JOIN       dbo.tblTeamDim       AS td
    ON     pd.t_id              = td.t_id
WHERE      pf.as_of_date        = (
               SELECT MAX(as_of_date)
               FROM   dbo.tblPlayerFact
           )
GROUP BY
    td.t_id,
    pf.as_of_date
ORDER BY
    total_team_salary DESC;



-- Q3 Author: HMA
-- How many players does each team currently have, and how  are they distributed across positions? I need to see team
-- name, position, and player count so I can identify gaps in our roster and plan recruitment accordingly.

SELECT
    td.t_id                          AS team_id,
    pos.p_id                         AS position_id,
    COUNT(pd.pl_id)                  AS player_count
FROM       dbo.tblPlayerDim     AS pd
JOIN       dbo.tblTeamDim       AS td
    ON     pd.t_id              = td.t_id
JOIN       dbo.tblPositionDim   AS pos
    ON     pd.p_id              = pos.p_id
GROUP BY
    td.t_id,
    pos.p_id
ORDER BY
    td.t_id,
    player_count DESC;



-- Q4 Author: HMA
-- Which players have the highest salary relative to their team, and how has their salary changed over time? I need
-- player name, team, salary amount, and the date so I can assess whether top earners represent good long term value.

SELECT
    pd.pl_name                       AS player_name,
    td.t_id                          AS team_id,
    pf.as_of_date                    AS salary_date,
    pf.mtd_salary                    AS monthly_salary
FROM       dbo.tblPlayerFact    AS pf
JOIN       dbo.tblPlayerDim     AS pd
    ON     pf.pl_id             = pd.pl_id
JOIN       dbo.tblTeamDim       AS td
    ON     pd.t_id              = td.t_id
ORDER BY
    pf.mtd_salary DESC,
    pd.pl_name,
    pf.as_of_date;



SELECT GETDATE() AS my_date;