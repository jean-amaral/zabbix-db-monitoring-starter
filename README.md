# Zabbix DB & Server Monitoring Starter (`Oracle` · `SQL Server` · `PostgreSQL` · `MySQL`)

Production-oriented Zabbix monitoring starter covering **Linux/Windows hosts and all four major relational databases** — featuring an **importable Zabbix 6.4/7.0 YAML template**, **engine-specific SQL health checks**, **backup freshness monitoring**, and a **low-noise alert matrix**.

> **Author:** Jean Amaral — Senior Database Administrator & Zabbix Monitoring Specialist  
> **Safety Note:** All paths, macros, and thresholds are reference examples. Always use least-privilege read-only monitoring accounts and tune thresholds to each workload's real baseline.

---

## What's Inside

| Area | File | Purpose |
| :--- | :--- | :--- |
| **Zabbix Template (YAML)** | [`templates/db_backup_age_template.yaml`](templates/db_backup_age_template.yaml) | Ready-to-import Zabbix 6.4+ template with macros, backup-age item, and 3 hysteresis triggers (`Warning`, `High`, `Disaster`) |
| **Oracle DB Checks** | [`sql_checks/oracle_health.sql`](sql_checks/oracle_health.sql) | Tablespace usage (`%`), FRA usage, blocking sessions, and hours since last `COMPLETED` RMAN backup |
| **SQL Server Checks** | [`sql_checks/sqlserver_health.sql`](sql_checks/sqlserver_health.sql) | Failed SQL Agent jobs (`24h`), blocking sessions, `Page Life Expectancy` (PLE), and `FULL`/`LOG` backup freshness |
| **PostgreSQL Checks** | [`sql_checks/postgresql_health.sql`](sql_checks/postgresql_health.sql) | Connection saturation (`%`), cache hit ratio, long-running/idle-in-transaction queries, and `pg_stat_archiver` WAL failures |
| **Alert Matrix** | [`docs/alert_matrix.md`](docs/alert_matrix.md) | Severity taxonomy (`Disaster / High / Warning / Info`), anti-flap guidance, and first-response actions |
| **Custom Check Script** | [`scripts/check_backup_age.sh`](scripts/check_backup_age.sh) | Lightweight Bash check returning hours since newest verified backup file (`-1` if missing) |
| **Agent 2 Config** | [`userparameters/sql_health_checks.conf`](userparameters/sql_health_checks.conf) | Safe `UserParameter` definitions for Zabbix Agent 2 (`UnsafeUserParameters=0`) |

---

## Monitoring Philosophy

1. **Native templates first:** Start with official Zabbix templates (`Linux by Zabbix agent`, `Oracle by ODBC`, `MSSQL by ODBC`, `PostgreSQL by Zabbix agent 2`, `MySQL by Zabbix agent 2`), then layer custom SQL/backup checks where gaps exist.
2. **Track backup freshness directly:** A running server with a silently broken RMAN/SQL/WAL backup is a hidden outage.
3. **Eliminate alert fatigue:** Every `High` or `Disaster` trigger maps to a documented first-response step and uses recovery expressions/hysteresis.

---

## Quick Import

1. Copy `scripts/check_backup_age.sh` to `/usr/local/bin/check_backup_age.sh` (`chmod 755`).
2. Copy `userparameters/sql_health_checks.conf` to `/etc/zabbix/zabbix_agent2.d/` and restart `zabbix-agent2`.
3. Import `templates/db_backup_age_template.yaml` in **Zabbix UI → Data collection → Templates → Import**.
4. Link the template to your DB hosts and override `{$BACKUP.DIR}` / `{$BACKUP.PATTERN}` macros per host.

---

## Resumo (PT-BR)

Starter prático em nível DBA/SRE para **monitoramento com Zabbix** cobrindo **Oracle DB, SQL Server, PostgreSQL e MySQL**, com **template YAML importável**, **queries de saúde específicas por SGBD** (tablespaces, FRA, RMAN, PLE, blocking, Agent jobs, WAL/archiver, cache hit ratio), script de idade de backup e matriz de severidade sem fadiga de alerta.

## License

MIT
