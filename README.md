# T3 Code — Trello tracker patch

A standalone issue-tracker implementation of Trello for forks of
[T3 Code](https://github.com/pingdotgg/t3code), packaged as a single patch
you apply to your fork. It adds Trello beside Linear and Jira: connect with an
API key + token, bind a board per project (or let T3 create one with
canonical workflow lists), then list, open, comment on, create, edit, and
move cards — from the UI and from agents.

## Compatibility

Generated against `pingdotgg/t3code@89ac19476b` (see `BASE`). The changes are
additive — one new package plus small registration edits — so forks near that
base should apply cleanly. Older or newer forks may conflict in a few known
spots: the migration registry (`Migrations.ts`), the WS handler map
(`apps/server/src/ws.ts`), Settings UI, i18n catalogs, and `pnpm-lock.yaml`
(regenerate with `vp i` after resolving).

## Apply

```sh
git checkout -b feat/trello-tracker
git apply --index ../t3-trello-tracker/patches/0001-trello-tracker.patch
vp i
vp test run packages/issue-tracker-trello
```

Then build/run your fork as usual (`vp run dev`, or your release build) and
connect Trello in **Settings → Source control & issues → Issue trackers**
(API key field + API token from <https://trello.com/app-key>).

### If your fork already has a migration 135

This patch adds migration `135_IssueTrackerBindingLists`. If that number is
taken on your fork, renumber before committing:

1. Rename `Migrations/135_IssueTrackerBindingLists.ts` (and its `.test.ts`)
   to the next free number.
2. Update the import and entry in `apps/server/src/persistence/Migrations.ts`
   and the test's `it.layer` name / `toMigrationInclusive` bound.

## What you get

- `packages/issue-tracker-trello` — the tracker (probe, provision, list,
  detail/comments, create, update, move/archive, candidates) with mocked-HTTP
  tests. No live Trello in CI.
- A binding model where board lists are states, archived cards are closed,
  and bridge-provisioned boards carry a default list plus Done/Canceled
  declared closed (visible in Trello, closed in T3).
- Settings “Create board” action for provisioning a board with
  Backlog/Todo/In Progress/Done/Canceled lists. (Web only for now.)
- User docs (`docs/user/source-control.md`) and a maintainer smoke runbook
  (`docs/operations/06_trello-smoke-test.md`).

Known v1 limits: no due dates/checklists/attachments/reactions/templates/
events/internal comments; card authors aren't reported; pasted card URLs
open read-only (the URL doesn't name its board); labels must already exist
on the board. See the user docs in the patch for the full list.

## Regenerating the patch

From a T3 Code checkout containing this work on top of `<base>`:

```sh
scripts/regen-patch.sh <base-commit>   # writes patches/0001-trello-tracker.patch
```

Update `BASE` afterwards. `vp i` after applying upstream changes keeps the
lockfile honest.

## Uninstall

Revert the applied commit. The migration's extra binding columns are ignored
by older code and can be left in place.

## License

MIT, as upstream (see `LICENSE`). T3 Code and Trello are trademarks of their
respective owners; this is an independent patch, not affiliated with either.
