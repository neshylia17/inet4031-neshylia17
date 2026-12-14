# Architecture

## The problem in my own words
Harborlight Logistics keeps shipping regressions to the Operations Support Desk. Marcus Reyes (CTO) wants a safer release process, Dana Okafor (Operations) wants plain-language visibility, and Elena Brandt (Compliance) wants an audit trail. The protect-master ruleset must keep working throughout.

## Diagram
```mermaid
flowchart LR
  Dev[Developer on VM] -->|pre-commit hooks| Commit[Commit]
  Commit -->|push branch| GH[GitHub repo]
  GH -->|pull request| WF[GitHub Actions runners]
  WF --> Req[Required: tofu fmt and validate, Prometheus chart render, security scan]
  WF --> New[Reporting only: dockerfile lint, shell lint, trivy, k6 health threshold]
  Req -->|all green| Merge[Merge to master]
  Merge -->|tag vX.Y.Z| Rel[Annotated release tag]
  Merge --> Deploy[deploy.sh by cron]
  Deploy -->|tofu apply| K3s[k3s on VM: web, db, exporter]
  K3s --> Prom[Prometheus]
  Rel -.->|rollback: point web.tf at old image tag| Deploy
```

## What we changed and why
| Change | Problem it serves | Evidence |
|--------|------------------|----------|
| Four new PR gates (dockerfile lint, shell lint, trivy, k6) | Marcus: fewer regressions | evidence/gate-runs.txt |
| Pre-commit hooks | Catch defects before the PR | evidence/precommit-rejection.txt |
| Web image runs as non-root user 10001 | Trivy finding DS-0002 | PR #21 |
| /health reports a version (v1.1.0) | Know which version is running | evidence/release-v1.0.0.txt |
| Versioned images and annotated tags | Traceable releases and rollback | CHANGELOG.md |
| Timed rollback rehearsal | Undo a bad release quickly | evidence/rollback-rehearsal.txt |
| RACI, risk register, roadmap, status report | Dana: visibility | the .md files in this folder |
