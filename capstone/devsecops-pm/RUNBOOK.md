# Runbook

## Check that everything is healthy
    kubectl get nodes
    kubectl get pods -n default
    curl -s http://$(kubectl get service web -o jsonpath='{.spec.clusterIP}'):8080/health
    ./capstone/devsecops-pm/collect-evidence.sh

## Set up a fresh clone
    python3 -m venv ~/devsecops-pm-venv
    ~/devsecops-pm-venv/bin/pip install -r capstone/devsecops-pm/requirements.txt
    export PATH="$HOME/devsecops-pm-venv/bin:$PATH"
    pre-commit install
    pre-commit run --all-files
Install shellcheck (apt), and hadolint, trivy, git-cliff, k6 as single binaries (ARM64 builds on this VM). Versions are in TOOL-VERSIONS.txt.

## Cut a release
1. Build the image: `docker build -t week-4-web:vX.Y.Z week-4/app`
2. Import it: `docker save week-4-web:vX.Y.Z -o /tmp/web.tar && sudo k3s ctr images import /tmp/web.tar && rm /tmp/web.tar`
3. Change the image tag in week-5/web.tf, open a PR, wait for all checks to be green, merge.
4. Tag: `git tag -a vX.Y.Z -m "message" && git push origin vX.Y.Z`
5. Regenerate the changelog: `git-cliff -o capstone/devsecops-pm/CHANGELOG.md` and commit by PR.
Never overwrite or delete an old image tag.

## Roll back a release
1. Edit week-5/web.tf to point at the previous tag (for example week-4-web:v1.0.0).
2. Open a PR, wait for green, merge.
3. Run `./capstone/devsecops-pm/rollback-timer.sh <PR number>` to merge and time it, or run `./week-7/deploy.sh` by hand.
4. Verify: `kubectl get deploy web -o jsonpath='{.spec.template.spec.containers[0].image}'` and the /health response.
Rehearsed result: about 1 to 1.5 minutes (evidence/rollback-rehearsal.txt).

## Add a new check safely
1. Add it as its own job with a clear name, with no `paths:` filter, in a workflow that runs on every pull request.
2. Watch it on several real PRs and tune out false alarms.
3. Confirm the name shown by `gh pr checks` matches what you will require.
4. Only then promote it by editing week-8/ruleset.json and sending it with `gh api --method PUT repos/{owner}/{repo}/rulesets/29369623 --input week-8/ruleset.json`.

## Remove a broken required check
If a required check never reports and nobody can merge:
1. Edit week-8/ruleset.json to delete that one check from required_status_checks. Keep the three Deploy gate jobs.
2. Send it: `gh api --method PUT repos/{owner}/{repo}/rulesets/29369623 --input week-8/ruleset.json`
3. Confirm: `gh api repos/{owner}/{repo}/rules/branches/master --jq '.[] | select(.type=="required_status_checks") | .parameters.required_status_checks[].context'`
4. Fix the check, prove it reports, then promote it again. Do not use an admin bypass.

## Current gates
Required: tofu fmt and validate, render the Prometheus chart, security scan.
Not required (reporting only): dockerfile lint, shell script lint, trivy config scan, k6 health threshold.
