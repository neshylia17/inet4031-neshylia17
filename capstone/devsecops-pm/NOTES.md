# Notes (becomes the RUNBOOK)

## The problem in my own words
Marcus Reyes (CTO) wants fewer regressions in statustracker. Today a change reaches master after only the three Deploy gate checks, and releases are "whatever is on master." Dana Okafor (Director of Operations) can't tell from GitHub what shipped or what could go wrong, and Elena Brandt (Compliance) needs proof of who approved each change.
Done means: extra automated checks on every PR (Dockerfile lint, shell lint, a Trivy scan, a k6 threshold), pre-commit hooks, two tagged releases with a changelog and a timed rollback, and a roadmap, RACI, risk register, and one-page status report Dana can read. The protect-master ruleset must keep working throughout.

## Commit message convention
Conventional Commits: `feat:`, `fix:`, `docs:`, `ci:`, `test:`, `chore:`.
Example: `feat: add hadolint job to pull request workflow`.

## Commands that worked (Week 11)
```bash
# environment checkpoint and ruleset "before" record
gh api repos/{owner}/{repo}/rulesets/29369623 > capstone/devsecops-pm/evidence/branch-protection.txt

# tools (ARM64 VM)
sudo apt-get install -y shellcheck python3-venv
python3 -m venv ~/devsecops-pm-venv
~/devsecops-pm-venv/bin/pip install pre-commit yamllint
# hadolint, trivy, git-cliff: downloaded arm64 release files, installed with sudo install -m 0755

# pre-commit
export PATH="$HOME/devsecops-pm-venv/bin:$PATH"
pre-commit install
pre-commit run --all-files

# evidence
./capstone/devsecops-pm/collect-evidence.sh
```

## Decisions
- ShellCheck blocks on warning and error only; info notes do not block.
- yamllint: document-start disabled, line length 160 as warning.
- No new check becomes required until Week 12 review.

## k6 gate (why it is new)
Week 10 smoke test checks `/` with p95 < 500 ms. The new gate `k6 health threshold` checks `/health` with p95 < 200 ms and under 1% errors, because probes and rebuild checks depend on that endpoint. It has no paths filter, so it runs on every PR and could be promoted later.

## Trivy false alarm (discussion answer)
Trivy first scanned the whole repo and failed on PR #21 because of findings in superseded week-3 and week-4 files. The live code in week-5 had 0 findings. I narrowed the scan to deployed code and kept week-4/app/Dockerfile in scope because the running image is built from it.
