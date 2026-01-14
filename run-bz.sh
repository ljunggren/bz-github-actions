#!/bin/bash

# run-bz.sh - Utility to run Boozang tests mirroring Jenkins pipeline logic
# Usage: Expects Environment Variables to be set

# defaults
: "${BRANCH:=master}"
: "${TEST:=}"
: "${WORKERS:=1}"
: "${FILTER:=}"
: "${NUMBER:=0}" # Build Number
: "${EXEMODE:=}"
: "${BASE:=https://staging-bh.boozang.com}"
: "${TOKEN:=476599f569bae30b24bfd3a7b6c450d2}"
: "${ENV:=0}"
: "${PROJECT:=6515cd7f81bcda470a5ef8db}"
: "${SELF:=0}"
: "${GROUP:=}"
: "${SCOPE:=}"
: "${PARAMETER:=}"
: "${SCHEDULE:=}"

echo "=========================================="
echo " Boozang Docker Runner"
echo "=========================================="
echo "Branch: $BRANCH"
echo "Test: $TEST"
echo "Workers: $WORKERS"
echo "Filter: $FILTER"
echo "Build Number Passed: $NUMBER"
echo "Exemode: $EXEMODE"

echo "Running $WORKERS processes for test: $TEST"

# Ensure reports directory exists
mkdir -p reports

# --- Worker setup loop ---
if [ "$WORKERS" -gt 1 ]; then
  echo "Setting up worker nodes..."
  counter=1
  while [ $counter -lt ${WORKERS} ]; do
    ((counter++))
    WORKER_URL="${BASE}/extension?token=${TOKEN}${PROJECT}&number=${NUMBER}&total=${WORKERS}&filter=${FILTER}&group=${GROUP}&scope=${SCOPE}&parameter=${PARAMETER}&env=${ENV}&key=${counter}&self=${SELF}#${PROJECT}/${BRANCH}"
    echo "Starting Worker $counter"
    nohup docker run --rm -v "$(pwd)/reports:/var/boozang/" --name="bzworkern${counter}" styrman/boozang-runner-dev "${WORKER_URL}" > "reports/out_${NUMBER}_${counter}.log" 2>&1 &
  done
  echo "All workers started."
else
  echo "Single worker mode (Master only)."
fi

echo "Starting master job..."

# Master URL Construction
MASTER_URL="${BASE}/extension?token=${TOKEN}${PROJECT}&number=${NUMBER}&total=${WORKERS}&filter=${FILTER}&group=${GROUP}&exemode=${EXEMODE}&scope=${SCOPE}&parameter=${PARAMETER}&env=${ENV}&key=1&self=${SELF}#${PROJECT}/${BRANCH}/${TEST}/run?schedule=${SCHEDULE}"

echo "Master URL: $MASTER_URL"

# Run Master
docker run --rm \
  -v "$(pwd)/reports:/var/boozang/" \
  --name=bzworkern1 \
  styrman/boozang-runner-dev \
  "${MASTER_URL}"

EXIT_CODE=$?

echo "Master job finished with exit code $EXIT_CODE"
exit $EXIT_CODE
