# Banking Payment App Operations & Triage Lab

## Overview
This repository simulates core **Application Operations (L1/L2)** workflows for a critical payment and transaction backend service. It focuses on proactive log monitoring, incident triage, structured troubleshooting (Runbook-driven operations), and basic SQL data verification.

## Key Operational Scenarios Covered
- **Log Triage & Alert Thresholds:** Automated Bash log analysis (`scripts/triage_logs.sh`) to detect transaction timeouts, connection failures, and critical errors, classifying system health into `OK`, `WARNING`, or `CRITICAL`.
- **Incident Response Runbook:** Standardized operating procedures (`RUNBOOK.md`) detailing initial diagnostics, containment, and escalation paths under strict SLA requirements.
- **Database Sanity Checks:** Basic SQL queries (`sql/ops_checks.sql`) for verifying failed or stuck transactions during operational incidents or post-release checks.

## Project Structure
- `logs/sample_payment.log` – Simulated payment gateway and backend transaction logs.
- `scripts/triage_logs.sh` – Shell script for automated error counting and health status reporting.
- `sql/ops_checks.sql` – Fundamental SQL queries for operational verification.
- `RUNBOOK.md` – Step-by-step incident triage and release verification guide.

## How to Run
```bash
chmod +x scripts/triage_logs.sh
./scripts/triage_logs.sh logs/sample_payment.log
