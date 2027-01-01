# Dependabot workflow

Dependabot checks weekly and opens PRs against `main`. Minor and patch updates arrive in one PR for Elixir packages and one for GitHub Actions. Major versions get their own PRs.

1. Merge the grouped PR first once CI is green. Use squash merge.
2. Read the release notes before merging a major version.
3. If a PR conflicts after another merge, comment `@dependabot rebase` and wait for CI to pass again.

- **Security alerts do not cover the Elixir packages.** GitHub does not read them from this repository. `mix hex.audit` and `mix deps.audit` in CI cover them, and CI only runs on PRs, so also run both by hand if there has been no PR for a while.
- **Dependabot pauses after about 90 days without activity on its PRs.** To wake it, open Insights → Dependency graph → Dependabot, choose **Recent update jobs**, then **Check for updates**.
