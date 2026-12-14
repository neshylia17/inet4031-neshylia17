
## How to run this (DevSecOps and PM track)
1. Clone the repo, then create the Python environment:
   `python3 -m venv ~/devsecops-pm-venv && ~/devsecops-pm-venv/bin/pip install -r capstone/devsecops-pm/requirements.txt`
2. Install the tools (see capstone/devsecops-pm/TOOL-VERSIONS.txt): shellcheck via apt, and hadolint, trivy, git-cliff, k6 as arm64 binaries.
3. Install the hooks (not stored in git): `export PATH="$HOME/devsecops-pm-venv/bin:$PATH" && pre-commit install && pre-commit run --all-files`
4. Build and import each release image: see "Cut a release" in capstone/devsecops-pm/RUNBOOK.md.
5. Collect evidence: `./capstone/devsecops-pm/collect-evidence.sh`
6. Roll back a release: see "Roll back a release" in the RUNBOOK.
