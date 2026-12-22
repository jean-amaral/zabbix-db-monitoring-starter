/*
=============================================================================
  PostgreSQL — Zabbix / Agent 2 Health Queries (Read-Only, Least Privilege)
  Author : Jean Amaral (Reference Template — Sanitized)
  Target : PostgreSQL 13+
=============================================================================
*/

-- 1) Active connection saturation (% of max_connections)
SELECT
    ROUND(
        (SELECT COUNT(*) FROM pg_stat_activity) * 100.0
        / NULLIF((SELECT setting::int FROM pg_settings WHERE name = 'max_connections'), 0),
        2
    ) AS connections_used_pct;

-- 2) Global buffer cache hit ratio %
SELECT
    ROUND(
        SUM(heap_blks_hit) * 100.0
        / NULLIF(SUM(heap_blks_hit) + SUM(heap_blks_read), 0),
        2
    ) AS cache_hit_ratio_pct
FROM pg_statio_user_tables;

-- 3) Long-running / stuck 'idle in transaction' sessions (> 5 minutes)
SELECT COUNT(*) AS stuck_tx_over_5m
FROM pg_stat_activity
WHERE state = 'idle in transaction'
  AND NOW() - state_change > INTERVAL '5 minutes';

-- 4) WAL archiver failures (detects broken PITR backups)
SELECT failed_count AS wal_archive_failed_count
FROM pg_stat_archiver;
