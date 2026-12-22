# Zabbix DB & Server Monitoring Starter

Practical reference layout for monitoring **production servers and databases** (`Linux`, `Windows`, `SQL Server`, `Oracle`, `MySQL`, `PostgreSQL`) with **Zabbix** — designed for **actionable alerts** and **low alert fatigue**.

> **Author:** Jean Amaral — Database Administrator & Zabbix Monitoring Specialist  
> **Note:** All paths, macros, and thresholds are generic reference examples. Validate thresholds against each workload's real baseline.

---

## What's Inside

| File | Purpose |
| :--- | :--- |
| [`docs/alert_matrix.md`](docs/alert_matrix.md) | Clean severity taxonomy (`Disaster / High / Warning / Info`), recommended trigger expressions, hysteresis ideas, and first-response actions |
| [`scripts/check_backup_age.sh`](scripts/check_backup_age.sh) | Lightweight check returning the age (in hours) of the newest verified backup file (`-1` if missing) for Zabbix Agent 2 |
| [`userparameters/sql_health_checks.conf`](userparameters/sql_health_checks.conf) | Sample Zabbix Agent `UserParameter` config demonstrating clean custom monitoring without exposing secrets |

---

## Monitoring Philosophy

1. **Alert on symptoms and risk, not noise:** Every `High` or `Disaster` trigger must map to a clear action.
2. **Use official Zabbix templates first:** Start with native templates (`Linux by Zabbix agent`, `MySQL by Zabbix agent 2`, `MSSQL by ODBC`, `Oracle by ODBC`) and add custom `UserParameter`s only for business/backup gaps.
3. **Track backup freshness directly:** A running server with a silently broken backup job is a hidden outage.
4. **Always add recovery expressions / hysteresis:** Avoid flapping alerts during normal batch windows or brief spikes.

---

## Quick Integration

1. Copy `scripts/check_backup_age.sh` to `/usr/local/bin/check_backup_age.sh` (`chmod 755`).
2. Place `userparameters/sql_health_checks.conf` in `/etc/zabbix/zabbix_agent2.d/` and restart `zabbix-agent2`.
3. Create an item using key `db.backup.age.hours[/var/backups/mysql]` (type: *Numeric (unsigned)* or *Numeric (float)*).
4. Add triggers following [`docs/alert_matrix.md`](docs/alert_matrix.md).

---

## Resumo (PT-BR)

Guia prático e sanitizado para **monitoramento de bancos de dados e servidores com Zabbix**, focado em alertas acionáveis (sem fadiga de alerta), matriz de severidade (`Disaster` a `Info`), verificação de **idade do último backup** e configuração segura de `UserParameter`.

## License

MIT
