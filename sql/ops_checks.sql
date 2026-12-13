-- Basic operational sanity checks for simulated payment transactions
-- Intended for quick triage during incidents or post-release verification

-- 1. Count failed or stuck transactions by status
SELECT status, COUNT(*) AS txn_count
FROM payment_transactions
WHERE status IN ('FAILED', 'TIMEOUT', 'ROLLBACK_FAILED', 'PENDING')
GROUP BY status
ORDER BY txn_count DESC;

-- 2. List recent critical/failed transactions from the last 1 hour
SELECT txn_id, amount, currency, status, error_code, created_at
FROM payment_transactions
WHERE status IN ('FAILED', 'TIMEOUT', 'ROLLBACK_FAILED')
  AND created_at >= NOW() - INTERVAL '1 hour'
ORDER BY created_at DESC;

-- 3. Check if any transaction is stuck in PENDING state for too long
SELECT txn_id, amount, currency, created_at
FROM payment_transactions
WHERE status = 'PENDING'
  AND created_at < NOW() - INTERVAL '15 minutes'
ORDER BY created_at ASC;
