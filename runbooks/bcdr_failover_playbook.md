# BCDR Failover & Failback Playbook

| Phase | Action | Target SLA | Responsible Team |
| :--- | :--- | :--- | :--- |
| **T+0m** | Automated health probe confirms primary region outage | `< 2 min` | SRE / Observability |
| **T+2m** | Execute ASR Recovery Plan & promote DR DB replica | `< 8 min` | Cloud Platform Lead |
| **T+10m** | Traffic Manager / DNS cutover + smoke verification | `< 5 min` | Network & App Ops |
| **T+15m** | Full Tier-1 workload availability in DR region | **RTO <= 15m** | Incident Commander |
| **Post-Incident** | Resynchronize replication & execute controlled failback | Planned Window | BCDR Governance |
