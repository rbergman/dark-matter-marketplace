# PROJECT INSTRUCTIONS

<!-- Keep this file to what is true of THIS repo: what it is, how to run it, what
     is decided, what is off-limits. General working practice belongs in the
     global steering if you have one, not here. Delete any section that stays empty. -->

## What this is

<!-- Two or three sentences: what the project does, who uses it, its current state. -->

## Commands

`just` is the command runner for humans and agents. The justfile is the contract:
a repeatable command becomes a recipe, not a shell snippet in a doc.

- `just check` is the full gate. Run it on the final candidate before integration.
- During iteration, run the focused tests and changed-scope lint that cover the change.

<!-- List project-specific recipes and the dev port, if the project pins one. -->

## Build order

Grow from a simple system that already works (Gall's Law): ship the smallest
working slice of the target, then add to it. Size the target by the product's
goal and the resources available, not by the size of the first slice.

## Commits and gates

- One logical change per commit, in Conventional Commits form (`type(scope): subject`).
  Reference beads in the body (`Closes bd-abc-123`).
- A failing required gate means the work is not done. Fix failures the change
  introduced. Track pre-existing failures separately instead of fixing them
  unasked. An approved exception is recorded as an exception, never as a pass.
- Do not bypass hooks or gates (`--no-verify`) without the operator's approval.
- When a size or complexity limit triggers, split the code into well-named
  files. Do not compress code to fit a metric.

## Review

A change to runtime behavior, a contract, or a shipped surface gets one
independent review pass before close: a fresh-context subagent or `/code-review`,
reading the exact reviewed commit. The author fixes the findings. Gates and
review catch different problems, so green gates do not replace it. Typo and
comment-only changes skip it.

## Beads and timbers

This repo tracks work with **beads** (`bd`) and commit reasoning with
**timbers**. Each tool appends its own usage section to this file at init
(`bd setup claude`, `timbers onboard`). Those sections are the source of truth
for the tool. Repo rules that conflict with them go outside the generated
blocks, where a regeneration cannot erase them, and take precedence over them.

- Work traces to a bead. Size each one xs/s/m/l/xl. For M+ or fuzzy work, the
  bead links a spec with acceptance criteria and a verification plan (see
  `dm-work:spec-shaping`).
  XS/S work needs only a bead description that a cold session can start from.
- A fresh clone runs `bd bootstrap`, not `bd init`.
- If `git ls-files .beads/issues.jsonl` lists the file, the repo syncs beads
  through git (legacy mode). Never run `bd dolt push` there: a later
  `bd bootstrap` would overwrite the tracked JSONL with the pushed state.
- Otherwise, if `sync.remote` is set in `.beads/config.yaml` (canonical mode),
  `bd dolt push` is the sync, not a no-op: run it after bead work, and `bd dolt pull` after `git pull`.
- `bd remember` memories stay in the local clone, except that `bd dolt push`
  sends them with the rest of the database. On a public remote they are public.

## Worktrees

Put worktrees outside the repo at `<parent>/<repo>.wt/<branch>`, the folder
named for its branch. Test runners, bundlers and file watchers crawl nested
copies, and `.gitignore` does not stop them. Whoever creates a worktree removes
it once its work has landed.

## Guardrail tiers

- **Ask first, unless already authorized:** merges, pushes to shared branches,
  destructive or irreversible operations, schema or contract choices. An
  authorization covers only the action and target it named.
- **Never-do:** enforced by a hook, not by prose. A never-do without an
  enforcing hook is an ask-first. Wire the hook (see `dm-work:repo-init`) or
  list the item above.

<!-- | Never-do | Enforcing hook | -->

## Settled Decisions

Items marked SETTLED are not revisited unless the operator asks.

<!-- | Decision | Date | Rationale | Status |
     |----------|------|-----------|--------|
     | Example: Auth uses JWT | 2025-01-15 | See docs/plans/auth.md | SETTLED | -->

## Where knowledge goes

- Design intent, decisions and acceptance criteria: `docs/` and bead-linked specs.
- Working rules every contributor needs: this file, or `.claude/rules/`.
- Personal, per-machine preferences: `CLAUDE.local.md` (not committed).
- Per-clone gotchas (library quirks, environment behavior): `bd remember`.
