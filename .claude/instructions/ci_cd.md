# CI/CD

## CI

`.github/workflows/ci.yml` runs on pull requests only. A new push cancels the older run for the same PR. Merging to `main` does not repeat it, which saves Actions minutes.

- **`test`**: starts Postgres 16, installs the Elixir and OTP versions set in the workflow, then runs `mix hex.audit`, `mix deps.audit`, the formatting check and `mix test`.
- **`openapi`**: lints `priv/openapi/*.yaml` and checks the PR's spec for breaking changes against its base branch.

Dialyzer runs in `mix precommit`, not in CI.

## CD

No deploy job. This is a template — downstream product repos wire up their own CD.

## When forking this template into a product service

Deploy by hand, or add a `deploy` job to `ci.yml`. Automatic deploys need a `push` trigger for `main`, because CI runs on pull requests only. Gate the job on `needs: [test]`. With that trigger, set the `concurrency` group to `ci-${{ github.event.pull_request.number || github.sha }}` so each merge keeps its own group. Typical shape for a Fly-hosted service:

```yaml
deploy:
  needs: [test]
  if: github.event_name == 'push' && github.ref == 'refs/heads/main'
  runs-on: ubuntu-latest
  concurrency: deploy-group
  steps:
    - uses: actions/checkout@v7
    - uses: superfly/flyctl-actions/setup-flyctl@master
    - run: flyctl deploy --remote-only
      env:
        FLY_API_TOKEN: ${{ secrets.FLY_API_TOKEN }}
```

Store the Fly token as the `FLY_API_TOKEN` repo secret. For other deploy targets (Render, a VM, Docker registry, etc.), swap out the last step — the gating pattern stays the same.
