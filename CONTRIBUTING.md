# Contributing

This is an opinionated template maintained primarily by a single developer. It's open source for transparency and reuse, not specifically as a community-driven project.

## Branches

- `main` is the only long-lived branch. Start each short-lived branch from an up-to-date `main`.
- Name branches `feat/<short-name>`, `fix/<short-name>` or `chore/<short-name>`. Use `feat` for new capabilities, `fix` for bugs, and `chore` for maintenance, CI or infrastructure.

## Bug reports

Issues are welcome. Please include steps to reproduce, expected vs actual behavior, and your Elixir/OTP versions.

## Pull requests

Before opening a PR, please open an issue first to discuss the change. Unsolicited PRs for new features will likely be closed — this template is intentionally minimal.

If your PR addresses an existing issue:

1. Fork and branch from `main`
2. Follow the conventions in `STYLE.md`
3. Ensure `mix precommit` passes (compile warnings, formatting, tests, dialyzer)
4. Use the commit format below for the PR title, because it becomes the commit on `main`

PRs merge to `main` with green CI, as a squash merge. GitHub deletes the branch afterwards.

## Commit messages

Use Conventional Commits with a shortcode gitmoji:

```text
<type>(<optional-scope>): :<gitmoji>: <subject>
feat: :sparkles: add session listing
```

- Types are `feat`, `fix`, `perf`, `docs`, `refactor`, `test`, `style`, `chore` and `deps`. Dependabot's own titles have no gitmoji.
- Start the subject with a lowercase imperative verb and leave off the final period. Keep each line within 100 characters.
- Explain motivation, tradeoffs and risk in the body when useful. Add a `BREAKING CHANGE: ...` footer for incompatible API changes.
- Leave out AI attribution and co-author trailers.
- Keep the text that `git revert` generates, and add any explanation after it.

## Not accepted

- Product-specific features (this is a generic template)
- Dependencies without clear justification
- Style/convention changes without prior discussion
