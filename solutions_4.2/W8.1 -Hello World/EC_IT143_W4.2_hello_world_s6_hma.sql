
-- Q: What is the current date and time?

-- A: Let's ask SQL Server and find out...

-- 1) Reload data
TRUNCATE TABLE dbo.t_helo_world;

INSERT INTO dbo.t_helo_world
       SELECT  v.my_message
             , v.current_date_time
         FROM  dbo.v_helo_world_load AS v;

-- 2) Review results
SELECT t.*
  FROM dbo.t_helo_world AS t;
