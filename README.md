
## How to run this (DevSecOps and PM track)
1. Clone the repo, then create the Python environment:
   `python3 -m venv ~/devsecops-pm-venv && ~/devsecops-pm-venv/bin/pip install -r capstone/devsecops-pm/requirements.txt`
2. Install the tools (see capstone/devsecops-pm/TOOL-VERSIONS.txt): shellcheck via apt, and hadolint, trivy, git-cliff, k6 as arm64 binaries.
3. Install the hooks (not stored in git): `export PATH="$HOME/devsecops-pm-venv/bin:$PATH" && pre-commit install && pre-commit run --all-files`
4. Build and import each release image: see "Cut a release" in capstone/devsecops-pm/RUNBOOK.md.
5. Collect evidence: `./capstone/devsecops-pm/collect-evidence.sh`
6. Roll back a release: see "Roll back a release" in the RUNBOOK.

## Rebuild on a fresh VM
1. Create the VirtualBox VM the same way as the original (same Ubuntu release, CPU, memory, disk, NAT, SSH and App port-forward rules). Write any changed host port here.
2. Install git and gh, run `gh auth login`, set `git config --global user.name` and `user.email`, then clone the repo.
3. Install Docker, k3s, OpenTofu, Helm and k6 by following the "Rebuild on a fresh VM" sections of the Week 7, 8 and 9 READMEs. Install `python3-venv` first: `sudo apt-get install -y python3-venv shellcheck`.
4. Create `week-5/terraform.tfvars` from `terraform.tfvars.example` (it is not in git).
5. Build and import BOTH release images before the first deploy:
   `git checkout v1.0.0 -- week-4/app && docker build -t week-4-web:v1.0.0 week-4/app`, import it, then the same for `v1.1.0` (see "Cut a release" in the RUNBOOK). Restore the working tree afterwards with `git checkout master -- week-4/app`.
6. Run `./week-7/deploy.sh`, then add the deploy and backup cron lines from the Week 7 and 9 READMEs.
7. Follow "How to run this" above (venv, tools, `pre-commit install`).
8. Proof of life: `pre-commit run --all-files` exits 0, `git tag -n` shows v1.0.0 and v1.1.0, the rollback command from the RUNBOOK works, and `gh api repos/{owner}/{repo}/rulesets` still lists protect-master.
