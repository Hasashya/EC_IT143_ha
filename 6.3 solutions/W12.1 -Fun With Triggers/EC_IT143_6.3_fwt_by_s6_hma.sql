

-- Q: How to keep track of who last modified a record?
-- A: Use an AFTER UPDATE trigger with SUSER_NAME()
--    Both last_modified_by and last_modified_date
--    are now automatically captured on every update

-- Q3: Can I apply these same patterns
--     to my My Communities data sets?

-- A3: Yes — any table that needs audit tracking
--     can use this same trigger pattern