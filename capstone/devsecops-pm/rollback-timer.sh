#!/usr/bin/env bash
# Usage: ./rollback-timer.sh <PR number>
# Times a rollback from "merge the rollback PR" until /health serves the old image.
set -uo pipefail
PR="$1"
SVC="http://$(kubectl get service web -o jsonpath='{.spec.clusterIP}'):8080/health"
START=$(date +%s)
echo "Start: $(date -u)"
gh pr merge "$PR" --merge
git switch master && git pull origin master
# wait for the Deploy gate on master, then deploy by hand
until ./week-7/deploy.sh 2>&1 | tee /dev/stderr | grep -qE "deployed|up to date"; do sleep 5; done
kubectl rollout status deploy/web --timeout=180s
until curl -s "$SVC" | grep -q '"status"' && ! curl -s "$SVC" | grep -q '"version"'; do sleep 2; done
END=$(date +%s)
echo "Image now: $(kubectl get deploy web -o jsonpath='{.spec.template.spec.containers[0].image}')"
echo "/health: $(curl -s "$SVC")"
echo "End: $(date -u)"
echo "Rollback took $((END - START)) seconds"
