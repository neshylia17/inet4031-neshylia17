# Rebuild Gap Log

Rebuild date: (fill in on the day)
VM: new VirtualBox VM
Started from commit: (run `git rev-parse --short HEAD` on the new VM)

## Gaps I already knew about before the rebuild
These came from building the original VM and are now in the README.
- python3-venv was missing, so the virtualenv failed until it was installed.
- The v1.0.0 and v1.1.0 images only existed in the old VM's k3s, so a rollback needs both built and imported first.
- pre-commit hooks are not stored in git, so `pre-commit install` is needed on every fresh clone.

## Gaps found during the real rebuild
| # | Step in README | What happened | Root cause | Fix (PR link) |
|---|---|---|---|---|
| 1 | | | | |

## What I would do differently
(fill in after the rebuild)
