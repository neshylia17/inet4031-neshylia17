# Risk Register

Score = Likelihood (1-5) x Impact (1-5). "Before" is the risk with no mitigation. "After" is the expected risk once the mitigation works.

| ID | Risk | Owner | L before | I before | Score before | Mitigation | L after | I after | Score after | Treatment |
|----|------|-------|----------|----------|--------------|------------|---------|---------|-------------|-----------|
| R-01 | A new required check never reports, so nobody can merge | Sam Whitfield | 3 | 5 | 15 | Add checks as non-required first, prove they run, promote only after several real PRs; no path filters on required checks; written removal steps in RUNBOOK | 1 | 5 | 5 | Reduce |
| R-02 | A bad release cannot be undone quickly | Student | 3 | 5 | 15 | Annotated tags tied to image tags, old image kept in k3s, timed rollback rehearsal | 1 | 3 | 3 | Reduce |
| R-03 | A change slows the incident list | Marcus Reyes | 3 | 4 | 12 | k6 p95 threshold checked on PRs | 1 | 3 | 3 | Reduce |
| R-04 | A noisy gate trains people to ignore or bypass it | Student | 4 | 3 | 12 | Severity thresholds, tune false alarms, warn-first rollout | 2 | 3 | 6 | Reduce |
| R-05 | A secret is committed to the repo | Student | 3 | 5 | 15 | Secrets in tfvars on the VM only, Trivy secret scan, example files | 1 | 4 | 4 | Reduce |
| R-06 | Pre-commit hooks are missing on a fresh clone | Student | 4 | 2 | 8 | pre-commit install step in README; CI runs the same checks | 2 | 2 | 4 | Reduce |
| R-07 | The VM is lost and the work cannot be rebuilt | Student | 2 | 5 | 10 | Everything in git, rebuild rehearsal in Week 13, gap log, VM snapshot | 1 | 3 | 3 | Reduce |
| R-08 | Dana misreads the status report | Student | 3 | 3 | 9 | Plain language, 400-word limit, read-aloud test with an outsider | 1 | 3 | 3 | Reduce |
| R-09 | Image tags are overwritten or removed, so rollback has nothing to return to | Student | 3 | 4 | 12 | New tag per release, never overwrite, keep old tag in k3s | 1 | 3 | 3 | Reduce |
| R-10 | Compliance cannot show who approved a change | Elena Brandt | 3 | 4 | 12 | PR-only merges, tags, changelog, RACI, PR history exported as evidence | 1 | 3 | 3 | Reduce |
| R-11 | Added tooling uses too much memory on the small VM | Student | 2 | 3 | 6 | Run scans on GitHub runners, keep cluster additions under 256Mi | 1 | 3 | 3 | Reduce |
| R-12 | Scope grows and milestones slip past the business review | Student | 4 | 4 | 16 | Fixed milestones, Week 12 feature freeze, weekly check against ROADMAP.md | 2 | 3 | 6 | Reduce |
