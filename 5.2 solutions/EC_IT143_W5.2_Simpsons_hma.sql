/***********************************************************************
NAME:     EC_IT143_W5.2_Simpsons_hma.sql
PURPOSE:  Answer four questions about a dataset

MODIFICATION LOG:
Ver    Date          Author              Description
-----  -----------   ---------           ----------------------------------------
1.0    04/18/2026    Hasashya Ali        1. Built this script for EC IT143

RUNTIME: 1s

NOTES:
This script answers four questions about given community datasets.

************************************************************************/

-- Q1 Author: Hasashya Ali
-- What is the total amount spent by each card member per spending category? I need to see card member name, category,
-- and total amount so I can understand where the most money is going and identify areas where spending can be reduced.


SELECT
    pe.Card_Member                   AS card_member,
    pe.Category                      AS spending_category,
    SUM(pe.Amount)                   AS total_spent
FROM       dbo.Planet_Express   AS pe
GROUP BY
    pe.Card_Member,
    pe.Category
ORDER BY
    pe.Card_Member,
    total_spent DESC;


-- Q2 Author: Hasashya Ali
-- What is the monthly spending trend for each card member over time? I need to see the card member name, month, year,
-- and total amount spent so I can identify months with unusually high spending and advise on better budgeting.


SELECT
    pe.Card_Member                   AS card_member,
    YEAR(pe.Date)                    AS spend_year,
    MONTH(pe.Date)                   AS spend_month,
    SUM(pe.Amount)                   AS total_spent
FROM       dbo.Planet_Express   AS pe
GROUP BY
    pe.Card_Member,
    YEAR(pe.Date),
    MONTH(pe.Date)
ORDER BY
    pe.Card_Member,
    spend_year,
    spend_month;

-- Q3 Author: Hasashya Muhammad
-- Which merchants or descriptions appear most frequently in the transaction history, and how much has been spent at
-- each? I need to see the description, number of transactions,
-- and total amount to identify the most regularly visited vendors by the family.


SELECT
    pe.Description                   AS merchant,
    COUNT(pe.Description)            AS transaction_count,
    SUM(pe.Amount)                   AS total_spent
FROM       dbo.Planet_Express   AS pe
GROUP BY
    pe.Description
ORDER BY
    transaction_count DESC,
    total_spent DESC;

-- Q4 Author: Hasashya Muhammad
-- What is the total value of cleared versus uncleared transactions for each card member? I need to see member
-- name, transaction status, and total amount so I can identify outstanding balances that may indicate payment 
--  delays or financial risk.


SELECT
    fv.Member_Name                   AS card_member,
    fv.Status                        AS transaction_status,
    COUNT(fv.Status)                 AS transaction_count,
    SUM(fv.Debit)                    AS total_debit,
    SUM(fv.Credit)                   AS total_credit
FROM       dbo.FBS_Viza_Costmo  AS fv
GROUP BY
    fv.Member_Name,
    fv.Status
ORDER BY
    fv.Member_Name,
    fv.Status;

SELECT GETDATE() AS my_date;