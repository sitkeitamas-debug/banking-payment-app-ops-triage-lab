# Incident Triage & Release Verification Runbook

## 1. Incident Triage Workflow (Log Alert)
When `scripts/triage_logs.sh` reports `WARNING` or `CRITICAL`:
1. **Identify Scope & Impact:** Check whether errors affect a single node (`pay-node-02`), a specific error code (`ERR_TIMEOUT`, `ERR_DB_LOCK`, `ERR_CONN_REFUSED`, `ERR_TXN_ROLLBACK`), or all payment traffic.
2. **Check Recent Events:** Review the exact timestamps and `TXN-*` IDs around the spike to see if retries succeeded or transactions failed permanently.
3. **Run Basic DB Sanity Checks:** Execute the queries in `sql/ops_checks.sql` to verify stuck (`PENDING`) or failed transactions.
4. **Escalate According to SLA:**
   - `WARNING`: Monitor closely, check upstream/downstream connectivity, document findings in the ticket.
   - `CRITICAL`: Escalate immediately to L2 / Application / On-Call engineers with timestamps, error codes, affected node/service, and sample `TXN-*` IDs.

## 2. Post-Release / Change Verification Checklist
After a deployment, configuration change, or service restart:
- Confirm the application/service process is running and healthy.
- Run `./scripts/triage_logs.sh <current_log_file>` to verify no new `ERROR` or `CRITICAL` spikes appeared.
- Check key flows (authorization, settlement, retry behavior) and confirm no stuck transactions remain.
- Document verification results and prepare rollback steps if anomalies persist.
