#!/bin/bash

LOG_FILE="$1"

if [ -z "$LOG_FILE" ] || [ ! -f "$LOG_FILE" ]; then
    echo "Usage: $0 <path_to_log_file>"
    exit 1
fi

TOTAL_LINES=$(wc -l < "$LOG_FILE")
WARN_COUNT=$(grep -c "\[WARN\]" "$LOG_FILE")
ERROR_COUNT=$(grep -c "\[ERROR\]" "$LOG_FILE")
CRIT_COUNT=$(grep -c "\[CRITICAL\]" "$LOG_FILE")

echo "=========================================="
echo " PAYMENT APP OPS - LOG TRIAGE SUMMARY"
echo "=========================================="
echo "Target Log : $LOG_FILE"
echo "Total Lines: $TOTAL_LINES"
echo "WARN       : $WARN_COUNT"
echo "ERROR      : $ERROR_COUNT"
echo "CRITICAL   : $CRIT_COUNT"
echo "------------------------------------------"

if [ "$CRIT_COUNT" -gt 0 ]; then
    echo "OVERALL STATUS: [CRITICAL] - Immediate L2/On-Call escalation required!"
elif [ "$ERROR_COUNT" -ge 3 ]; then
    echo "OVERALL STATUS: [WARNING] - High error rate detected, investigate root cause."
else
    echo "OVERALL STATUS: [OK] - System operating within normal SLA parameters."
fi

echo "------------------------------------------"
echo "Recent Critical & Error Events:"
grep -E "\[(ERROR|CRITICAL)\]" "$LOG_FILE"
echo "=========================================="
