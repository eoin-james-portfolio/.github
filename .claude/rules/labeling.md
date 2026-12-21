# Labels

Every repo in this org uses one label set, defined in [labels.yml](../../labels.yml) at the root of this repo. Each fact lives in one place: kind of work is the issue type, work state is the board Status, and labels hold only the facts below. How they are used: the domain's `portfolio.md`, "Board and labels".

| Group | Labels |
|---|---|
| Flow | `needs-refinement`, `ready`, `blocked`, `live` |
| Area | `eval`, `tooling`, `docs` |
| Dependabot | `dependencies`, `python`, `github_actions` |

- `needs-refinement` → `ready`: a Task, Bug or Feature is ready when it has a clear check for done; an Experiment when it names its claim, baseline, seeds and kill line. A Milestone issue becomes `ready` or `live` only when the owner approves it.
- `live`: the one open issue for a live milestone, at most 2 across the org. All live work: `org:<owner> label:live is:open`.
- No other labels: no `type:*`, `status:*`, `data:*`, `model:*`, `source:*` or `epic`.

## Sync

From this repo, create or update the set in one repo or in all of them. It never deletes a label.

```bash
./scripts/label-sync.sh <owner> <repo-name>   # one repo
./scripts/label-sync.sh <owner>               # every non-archived repo
```

## Changing the set

Open an issue here, change `labels.yml` and `portfolio.md` together, then sync. Removing a label from repos is a separate, manual step.
