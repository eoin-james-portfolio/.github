# .github

The account's shared repo: reusable CI workflows, label schema, shared lint config and contributing docs that every repo inherits. Public repo. Changes here affect every repo that calls it.

## Run
- Label sync: `./scripts/label-sync.sh <owner> [repo ...]` (applies `labels.yml`, create or update only; no repos given means all)
- No test suite. Validate a workflow change by calling it from one repo's PR before pinning other repos to it.

## Layout
- `.github/workflows/`: reusable `ci-python.yml`, `ci-node.yml`, `ci-lint.yml`, `org-gate.yml`; repo-local workflows (`ci.yml`, `gate.yml`, `ruff.yml`, `quality-gate.yml`, `monitor-org-prs.yml`, `sync-org-standards.yml`, ...)
- `.claude/rules/`: `labeling.md`, `python.md`, `quality-gate.md` (loaded by every session in this account)
- `labels.yml`: the org label set; `scripts/label-sync.sh`; `archive/`: retired files
- `docs/`: `new-repo-setup.md`, `reusable-ci.md`, `AUTO-MERGE-SYSTEM.md`; `CONTRIBUTING.md`, `ruff.toml` at root
- `plugin/`: the account plugin `portfolio-kit` (shared skills and agents); this repo is its marketplace (`.claude-plugin/marketplace.json`)

## Rules
- Callers pin reusable workflows by full commit SHA in `uses:` lines. Do not move or rewrite a tag or SHA a repo already uses; publish a new one and bump callers.
- Keep `ruff.toml` and the rules files as the single source; repos must not copy them.
- Do not hard-code the owner name in anything but `uses:` lines and URLs.

## Done means
- A caller repo's CI is green against the changed workflow, and `docs/reusable-ci.md` matches the new inputs.
