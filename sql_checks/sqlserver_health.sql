/*
=============================================================================
  SQL Server — Zabbix / ODBC Health Queries (Read-Only, Least Privilege)
  Author : Jean Amaral (Reference Template — Sanitized)
  Target : SQL Server 2016+
=============================================================================
*/

-- 1) Failed SQL Server Agent jobs in the last 24 hours
SELECT COUNT(*) AS failed_jobs_24h
FROM msdb.dbo.sysjobhistory AS h
WHERE h.run_status = 0 -- Failed
  AND h.step_id = 0    -- Job outcome row
  AND msdb.dbo.agent_datetime(h.run_date, h.run_time) >= DATEADD(HOUR, -24, GETDATE());

-- 2) Currently blocked sessions waiting > 60 seconds
SELECT COUNT(*) AS blocked_sessions_over_60s
FROM sys.dm_exec_requests
WHERE blocking_session_id <> 0
  AND wait_time > 60000;

-- 3) Page Life Expectancy (PLE) in seconds (baseline trend indicator)
SELECT cntr_value AS page_life_expectancy_sec
FROM sys.dm_os_performance_counters
WHERE counter_name = N'Page life expectancy'
  AND object_name LIKE N'%Buffer Manager%';

-- 4) Oldest FULL backup age (hours) among ONLINE user databases (-1 if missing)
SELECT
    ISNULL(MAX(ISNULL(DATEDIFF(HOUR, last_full, GETDATE()), -1)), -1) AS max_hours_since_full
FROM (
    SELECT
        d.name,
        MAX(CASE WHEN b.[type] = 'D' THEN b.backup_finish_date END) AS last_full
    FROM sys.databases AS d
    LEFT JOIN msdb.dbo.backupset AS b
        ON b.database_name = d.name
    WHERE d.state_desc = N'ONLINE'
      AND d.database_id > 4
    GROUP BY d.name
) AS s;
