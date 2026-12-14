#!/usr/bin/env bash
# Repeatable evidence collector for the DevSecOps and PM track.
# Run from anywhere inside the repo: ./capstone/devsecops-pm/collect-evidence.sh
set -uo pipefail

REPO_ROOT="$(git rev-parse --show-toplevel)"
cd "$REPO_ROOT" || exit 1
export PATH="$HOME/devsecops-pm-venv/bin:$PATH"

OUT="capstone/devsecops-pm/evidence/run-$(date -u +%Y%m%dT%H%M%SZ)"
mkdir -p "$OUT"

# run <name> <command...>: saves the command, time, output, and exit code
run() {
  local name="$1"; shift
  {
    echo "# command: $*"
    echo "# time: $(date -u)"
    "$@"
    echo "# exit code: $?"
  } > "$OUT/$name.txt" 2>&1
}

run git-state       git log --oneline -20
run git-branches    git branch -a
run git-tags        git tag -n
run tool-versions   bash -c 'git --version; shellcheck --version | sed -n 2p; hadolint --version; trivy --version | head -1; k6 version; git-cliff --version; pre-commit --version; yamllint --version'
run cluster-nodes   kubectl get nodes
run cluster-pods    kubectl get pods -A
run app-health      bash -c 'curl -s "http://$(kubectl get service web -o jsonpath="{.spec.clusterIP}"):8080/health"'
run ruleset-list    gh api "repos/{owner}/{repo}/rulesets" --jq '.[] | "\(.id) \(.name) \(.enforcement)"'
run required-checks gh api "repos/{owner}/{repo}/rules/branches/master" --jq '.[] | select(.type == "required_status_checks") | .parameters.required_status_checks[].context'
run recent-prs      gh pr list --state all --limit 20 --json number,title,state,mergedAt
run shellcheck      bash -c 'git ls-files "*.sh" | xargs shellcheck --severity=warning'
run hadolint        bash -c 'git ls-files | grep -E "(^|/)Dockerfile" | xargs -r -n1 hadolint'
run precommit       pre-commit run --all-files
run trivy-config    trivy config --quiet --severity HIGH,CRITICAL week-5

( cd "$OUT" && sha256sum ./*.txt > SHA256SUMS )
echo "Evidence written to $OUT"
