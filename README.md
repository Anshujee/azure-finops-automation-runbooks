# Azure FinOps, Automation Runbooks & Governance

[![PowerShell](https://img.shields.io/badge/PowerShell-Azure_Automation-5391FE?style=for-the-badge&logo=powershell&logoColor=white)](#)
[![Python](https://img.shields.io/badge/Python-3.11+-3776AB?style=for-the-badge&logo=python&logoColor=white)](#)
[![FinOps](https://img.shields.io/badge/FinOps-Cost_Management-22C55E?style=for-the-badge)](#)

Production-ready **Azure Automation Runbooks**, **FinOps Cost Management** scripts, and **Azure Policy** definitions for automated VM Start/Stop scheduling, orphaned resource cleanup, patch/update automation, and tag compliance.

---

## Automation & Observability Flow

```mermaid
flowchart LR
    Schedule["Azure Automation Schedule"] --> Runbook1["VM Start/Stop Runbook"]
    Schedule --> Runbook2["Resource Cleanup (Python)"]
    Schedule --> Runbook3["Patch / Update Automation"]
    Runbook1 --> Monitor["Azure Monitor & Log Analytics"]
    Runbook2 --> Cost["Cost Management (Budgets & Alerts)"]
    Runbook3 --> Policy["Azure Policy & Defender for Cloud"]
```

---

## Repository Structure

```text
azure-finops-automation-runbooks/
├── policies/
│   └── require-cost-tags.json          # Azure Policy: Enforce CostCenter & Environment tags
├── runbooks/
│   ├── vm-start-stop-schedule.ps1      # Non-Prod VM Start/Stop Scheduling
│   ├── resource-cleanup.py             # Orphaned Disks & Unattached NICs Cleanup
│   └── patch-update-automation.ps1     # Automated OS Patching & Compliance
├── .gitignore
└── README.md
```

---

## Quick Start

```powershell
# Test VM Start/Stop Runbook in Dry-Run mode
./runbooks/vm-start-stop-schedule.ps1 -Environment "Non-Prod" -Action "Stop" -WhatIf
```
