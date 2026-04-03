#!/usr/bin/env bash

set -euo pipefail

CLUSTER_ID=$1
DATABASE=$2
DB_USER=$3
PROFILE=$4
SQL=$5
REGION=${6:-us-east-1}


TIMEOUT=${TIMEOUT_SECONDS:-300}   # default 5 minutes
echo "Cluster id: $CLUSTER_ID"
echo "Database: $DATABASE"
echo "DB User: $DB_USER"
echo "Profile: $PROFILE"
echo "Region: $REGION"
echo "Running Query: $SQL"
echo "Timeout: ${TIMEOUT}s"

ID=$(aws redshift-data execute-statement \
  --region "$REGION" \
  --cluster-identifier "$CLUSTER_ID" \
  --database "$DATABASE" \
  --db-user "$DB_USER" \
  --profile "$PROFILE" \
  --sql "$SQL" \
  --query Id \
  --output text)
echo "Statement ID: $ID"
START_TIME=$(date +%s)

while true; do
  STATUS=$(aws redshift-data describe-statement \
    --region "$REGION" \
    --id "$ID" \
    --query Status \
    --output text)
  NOW=$(date +%s)
  ELAPSED=$((NOW - START_TIME))
  echo "Status: $STATUS (elapsed: ${ELAPSED}s)"
  # Timeout check
  if (( ELAPSED > TIMEOUT )); then
    echo "Timeout exceeded (${TIMEOUT}s). Cancelling statement..."
    aws redshift-data cancel-statement \
      --region "$REGION" \
      --id "$ID" || true
    echo "Statement cancelled."
    exit 1
  fi

  case "$STATUS" in
    FINISHED)
      echo "Finished Query: "$SQL" in ${ELAPSED}s"
      break
      ;;
    FAILED|ABORTED)
      echo "Statement failed!"
      ERROR=$(aws redshift-data describe-statement \
        --region "$REGION" \
        --id "$ID" \
        --query Error \
        --output text)
      echo "Error: $ERROR"
      exit 1
      ;;
    SUBMITTED|PICKED|STARTED)
      sleep 2
      ;;
    *)
      echo "Unknown status: $STATUS"
      exit 1
      ;;
  esac
done

echo "-----------------------------"
