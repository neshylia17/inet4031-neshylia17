# QA Report

Author and tester: Student

| ID | Test case | Expected result | Actual result | Status |
|----|-----------|-----------------|---------------|--------|
| QA-01 | Run `pre-commit run --all-files` on a clean branch | Exit code 0 | Exit 0 (evidence/precommit-clean-run.txt) | Pass |
| QA-02 | Commit a shell script with a syntax error | Commit rejected by ShellCheck | Rejected (evidence/precommit-rejection.txt) | Pass |
| QA-03 | Commit a YAML file with a syntax error | Commit rejected by yamllint | Rejected (evidence/precommit-rejection.txt) | Pass |
| QA-04 | Open PR with a Dockerfile that runs as root | Hadolint or Trivy job fails red | Not yet run | Pending |
| QA-05 | Open PR with an unquoted variable in a shell script | ShellCheck job fails red | Not yet run | Pending |
| QA-06 | Open PR that slows /health above the k6 threshold | k6 job fails red | Not yet run | Pending |
| QA-07 | Open PR with a known-vulnerable setting | Trivy job fails red | Not yet run | Pending |
| QA-08 | Open a good PR after new checks exist | All checks green, PR merges | Not yet run | Pending |
| QA-09 | Confirm required checks list after changes | Three Deploy gate jobs still required | Not yet run | Pending |
| QA-10 | Roll back v1.1.0 to v1.0.0 | Old image serves /health in under 5 minutes | Not yet run | Pending |
| QA-11 | Run collect-evidence.sh twice | Two timestamped folders, no errors | Run once (run-20261214T031812Z) | Partial |
