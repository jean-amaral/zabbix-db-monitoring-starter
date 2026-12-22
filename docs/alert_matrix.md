# Zabbix Alert Severity Matrix (Database & Host Baseline)

Baseline thresholds designed to **reduce alert fatigue** while catching real outages and silent backup failures early. Adjust per environment baseline during the first 7 days of monitoring.

| Metric | Warning | High | Disaster | Anti-Flap Tip | First-Response Action |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Agent / Host Reachability** | — | No data `> 3m` | No data `> 10m` | Confirm ICMP vs. agent separately | Check host power, network/firewall, and `zabbix-agent2` status |
| **CPU Utilization** | `avg(15m) > 80%` | `avg(15m) > 92%` | — | Use `avg(15m)`, not single sample | Identify top query/process; check scheduled batch/ETL window |
| **Available Memory** | `< 15%` for `10m` | `< 7%` for `5m` | — | Exclude reclaimable cache on Linux | Inspect DB buffer pool sizing, connections, and OOM risk |
| **Disk Free Space (Data/Log)** | `< 20%` | `< 10%` | `< 5%` | Separate data, log, and backup volumes | Clean verified temp files, rotate logs, check autogrowth/wal |
| **Database Service Down** | — | — | Ping failed `2x` | Alert only after 2 consecutive checks | Verify service state, disk space, and DB error log before restart |
| **Active Connections (%)** | `> 75%` of max | `> 90%` of max | `>= 98%` of max | Wait `5m` to ignore transient bursts | Check app pool leaks, long-running/blocking transactions |
| **Backup Age (`db.backup.age.hours`)** | `> 26h` | `> 36h` | `== -1` (missing) or `> 48h` | Run check every `15m` | Inspect backup job log, disk quota, S3 upload errors, and credentials |
| **SSL Certificate Expiry** | `< 21d` | `< 7d` | `< 2d` | Check daily | Verify auto-renewal timer/ACME challenge and DNS propagation |

## Suggested Maintenance Discipline
- **Severity mapping:** `Disaster` = service stopped or data-loss risk; `High` = immediate engineering attention; `Warning` = review next business day; `Info` = trend/audit only.
- **Documentation field:** Every trigger description should include a 1-line link or instruction explaining what to inspect first.
