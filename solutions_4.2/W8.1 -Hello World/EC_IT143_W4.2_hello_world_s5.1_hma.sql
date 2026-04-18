-- Q: What is the current date and time?

-- A: Let's ask SQL Server and find out...

SELECT  v.my_message
      , v.current_date_time
  INTO dbo.t_helo_world
  FROM dbo.v_helo_world_load AS v;