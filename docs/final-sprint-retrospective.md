# Final Sprint Retrospective

## Individual Reflection

**What worked well:** I added every new check as a non-required job first, so a broken check could never lock me out of merging. The protect-master ruleset stayed identical from start to finish, and I proved it with a before and after comparison. Rehearsing the rollback also paid off: going from v1.1.0 back to v1.0.0 took about a minute and a half, well under the five-minute goal, because I kept every old image tag in k3s.

**What was hard:** My Trivy check failed on a clean pull request because it scanned old week-3 and week-4 files that I had replaced long ago. I had to decide which findings were real and which were noise. I narrowed the scan to the code I actually deploy, and I fixed the one real finding (the web image had no non-root USER line). I also made mistakes along the way, like committing a test file to the wrong branch and writing a timer script whose loop never ended. I caught both, undid them, and recorded the real timings from the deploy log instead of guessing.

**What I would do differently:** I would prove that the k6 performance gate can fail before relying on it. It passed on every pull request but I never showed it going red, so I cannot honestly claim it catches slowdowns. I would also start the roadmap, project board, and issues in week 11 so the planning is visible from the beginning, instead of writing the documents after the technical work.

**What I learned about gates and risk:** A gate is only useful if people trust it. A check that raises false alarms teaches people to ignore it or work around it, which is a bigger risk than the problem it was meant to catch. Tuning a gate matters as much as adding it, and new checks should earn their way to "required" by running on real pull requests first. I also learned that evidence has to be real output from a real run. Tags, a changelog, and pull request history answer the question "who approved this and what was checked?", and that matters for the compliance officer as much as the engineers.
