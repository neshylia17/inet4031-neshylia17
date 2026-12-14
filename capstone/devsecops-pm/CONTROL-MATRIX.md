# Control Matrix

Business problem: Harborlight Logistics keeps shipping regressions to the Operations Support Desk. The CTO (Marcus Reyes) wants a safer release process. The Director of Operations (Dana Okafor) wants plain-language visibility. The Compliance Officer (Elena Brandt) wants an audit trail.

| ID | Control | Type | Risk addressed | Tool or mechanism | Owner | Evidence file | Status |
|----|---------|------|----------------|-------------------|-------|---------------|--------|
| C-01 | Changes reach master only by pull request | Preventive | Unreviewed change reaches production | protect-master ruleset | Student | evidence/branch-protection.txt | Implemented |
| C-02 | Three Deploy gate jobs required before merge | Preventive | Broken infrastructure code merges | tofu fmt and validate, Prometheus chart render, Checkov security scan | Student | evidence/branch-protection.txt | Implemented |
| C-03 | No bypass actors on the ruleset | Preventive | Someone skips the gates | Ruleset bypass list is empty | Student | evidence/branch-protection.txt | Implemented |
| C-04 | Dockerfile lint on every PR | Preventive | Insecure or sloppy image build | Hadolint (PR job) | Student | evidence/gate-runs.txt | Planned (Week 12) |
| C-05 | Shell script lint on every PR | Preventive | Script bugs such as unquoted variables | ShellCheck (PR job) | Student | evidence/gate-runs.txt | Planned (Week 12) |
| C-06 | Image and config vulnerability scan | Detective | Known CVEs or misconfiguration ship | Trivy (PR job) | Student | evidence/gate-runs.txt | Planned (Week 12) |
| C-07 | Performance threshold on /incidents path | Preventive | Change makes the app slower | k6 threshold in load-test.yml | Student | evidence/gate-runs.txt | Planned (Week 12) |
| C-08 | Local pre-commit hooks | Preventive | Defects reach the PR stage | pre-commit (ShellCheck, yamllint, Hadolint) | Student | evidence/precommit-clean-run.txt, evidence/precommit-rejection.txt | Implemented |
| C-09 | Severity threshold for lint findings | Administrative | Noisy gates get bypassed | ShellCheck severity=warning, yamllint config | Student | .pre-commit-config.yaml, .yamllint.yaml | Implemented |
| C-10 | New checks start non-required, then promoted | Administrative | A broken required check locks everyone out | Staged rollout plan in RUNBOOK | Student | RUNBOOK.md | Planned (Week 12) |
| C-11 | Commit message convention | Administrative | Changelog is unreadable | Conventional Commits | Student | NOTES.md | Implemented |
| C-12 | Annotated semantic-version tags | Administrative | Nobody knows which version is running | git tag -a vX.Y.Z | Student | CHANGELOG.md | Planned (Week 12) |
| C-13 | Generated changelog per release | Detective | Cannot see what changed between versions | git-cliff | Student | CHANGELOG.md | Planned (Week 13) |
| C-14 | Timed, rehearsed rollback | Corrective | Bad release cannot be undone quickly | RUNBOOK rollback steps, web.tf image tag | Student | evidence/rollback-rehearsal.txt | Planned (Week 13) |
| C-15 | Containers have resource limits and no privilege escalation | Preventive | One pod starves the node or escalates | Checkov rules on week-5/ | Student | evidence/branch-protection.txt | Implemented |
| C-16 | Automated evidence collection | Detective | Claims cannot be verified | collect-evidence.sh | Student | evidence/ (timestamped runs) | Implemented |
| C-17 | Secrets kept out of git | Preventive | Credentials leak | terraform.tfvars not committed, example file only | Student | RUNBOOK.md | Implemented |
| C-18 | Scheduled database backup and restore | Corrective | Data loss | week-9/backup.sh, restore.sh | Student | week-9 README | Implemented |
| C-19 | Risk register reviewed weekly | Administrative | Risks go unnoticed | RISK-REGISTER.md | Student | RISK-REGISTER.md | Implemented |
| C-20 | Plain-language status report | Administrative | Sponsor cannot tell if work is on track | STATUS-REPORT.md | Student | STATUS-REPORT.md | Planned (Week 13) |
