/*
=============================================================================
  Oracle DB — Zabbix / ODBC Health Queries (Read-Only, Least Privilege)
  Author : Jean Amaral (Reference Template — Sanitized)
  Target : Oracle 19c / 21c / 23ai
=============================================================================
*/

-- 1) Tablespace utilization % (warn > 85%, high > 92%, disaster > 97%)
SELECT
    tablespace_name,
    ROUND(used_percent, 2) AS used_pct
FROM dba_tablespace_usage_metrics
ORDER BY used_percent DESC;

-- 2) Fast Recovery Area (FRA) net utilization %
SELECT
    ROUND(((space_used - space_reclaimable) / NULLIF(space_limit, 0)) * 100, 2) AS fra_net_used_pct
FROM v$recovery_file_dest;

-- 3) Blocking sessions currently waiting on locks (> 60s)
SELECT
    COUNT(*) AS blocking_sessions_over_60s
FROM v$session
WHERE blocking_session IS NOT NULL
  AND seconds_in_wait > 60;

-- 4) Hours since last COMPLETED RMAN DB backup (-1 if none found)
SELECT
    COALESCE(ROUND((SYSDATE - MAX(end_time)) * 24, 1), -1) AS hours_since_last_good_rman
FROM v$rman_backup_job_details
WHERE input_type IN ('DB FULL', 'DB INCR')
  AND status = 'COMPLETED';
