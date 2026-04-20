#!/bin/bash
# Simulate a burst of failed transactions
for i in $(seq 1 30); do
  TIMESTAMP=$(date -Iseconds)
  curl -s -X POST "http://localhost:9200/bank-logs/_doc" \
    -H "Content-Type: application/json" \
    -d "{\"timestamp\":\"$TIMESTAMP\",\"service\":\"bank-transfer\",\"transaction_id\":\"stress-$i\",\"amount\":5000,\"status\":\"failed\",\"error\":\"insufficient_funds\"}"
  echo "Sent failed transaction $i"
done
echo "Stress test completed. Check Kibana dashboard."
