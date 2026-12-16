# Agent Instructions

## Dark Matter releases (Codex and Claude)

When landing a change, capture the previous remote main SHA before the push or GitHub merge. After it lands, fetch origin and compare that SHA with the actual new remote main, including fast-forwards and squashes. Use the full range, even when the final commit only updates Beads.

```sh
git fetch origin main
SHA=$(git rev-parse FETCH_HEAD)
git diff --name-only "$BEFORE" "$SHA" -- plugins/ .claude-plugin/
```

A successful empty diff needs no rollout. Feature branch pushes alone never trigger installation. If the baseline is missing, recover it from the merge event or last verified release. A failed comparison is unresolved.

For any plugin or catalog change, the merge owner automatically runs **dm-work:plugin-propagation** for Codex and Claude on both the laptop and Grizz. Bob has authorized routine updates and coordination with the Grizz session. Do not wait for a separate request. Follow the [landed skill](plugins/workflow/skills/plugin-propagation/SKILL.md) even when updating the skill itself.

Keep the release bead open until both hosts verify the same SHA and matching plugin receipts. Record blockers and retry the missing checks if a host is offline. Report the merge and rollout separately. Tracker-only follow-ups do not restart the rollout.

This project uses **bd** (beads) for issue tracking.

## Quick Reference

```bash
bd ready              # Find available work
bd show <id>          # View issue details
bd update <id> --claim  # Claim work atomically
bd close <id>         # Complete work
bd remember "insight"  # Persist learning across sessions
```

## Non-Interactive Shell Commands

**ALWAYS use non-interactive flags** with file operations to avoid hanging on confirmation prompts.

Shell commands like `cp`, `mv`, and `rm` may be aliased to include `-i` (interactive) mode on some systems, causing the agent to hang indefinitely waiting for y/n input.

**Use these forms instead:**
```bash
# Force overwrite without prompting
cp -f source dest           # NOT: cp source dest
mv -f source dest           # NOT: mv source dest
rm -f file                  # NOT: rm file

# For recursive operations
rm -rf directory            # NOT: rm -r directory
cp -rf source dest          # NOT: cp -r source dest
```

**Other commands that may prompt:**
- `scp` - use `-o BatchMode=yes` for non-interactive
- `ssh` - use `-o BatchMode=yes` to fail instead of prompting
- `apt-get` - use `-y` flag
- `brew` - use `HOMEBREW_NO_AUTO_UPDATE=1` env var

<!-- BEGIN BEADS INTEGRATION -->
## Issue Tracking with bd (beads)

**IMPORTANT**: This project uses **bd (beads)** for ALL issue tracking. Do NOT use markdown TODOs, task lists, or other tracking methods.

### Why bd?

- Dependency-aware: Track blockers and relationships between issues
- Git-friendly: Syncs via git-tracked JSONL (`bd export` / `bd import`)
- Agent-optimized: JSON output, ready work detection, discovered-from links
- Prevents duplicate tracking systems and confusion

### Quick Start

**Check for ready work:**

```bash
bd ready --json
```

**Create new issues:**

```bash
bd create "Issue title" --description="Detailed context" -t bug|feature|task -p 0-4 --json
bd create "Issue title" --description="What this issue is about" -p 1 --deps discovered-from:bd-123 --json
```

**Claim and update:**

```bash
bd update <id> --claim --json
bd update bd-42 --priority 1 --json
```

**Complete work:**

```bash
bd close bd-42 --reason "Completed" --json
```

### Issue Types

- `bug` - Something broken
- `feature` - New functionality
- `task` - Work item (tests, docs, refactoring)
- `epic` - Large feature with subtasks
- `chore` - Maintenance (dependencies, tooling)

### Priorities

- `0` - Critical (security, data loss, broken builds)
- `1` - High (major features, important bugs)
- `2` - Medium (default, nice-to-have)
- `3` - Low (polish, optimization)
- `4` - Backlog (future ideas)

### Workflow for AI Agents

1. **Check ready work**: `bd ready` shows unblocked issues
2. **Ad hoc request?** Create a bead first: `bd create "Title" --description="Context" -t task -p 2`
3. **Claim your task atomically**: `bd update <id> --claim`
4. **Work on it**: Implement, test, document
5. **Discover new work?** Create linked issue:
   - `bd create "Found bug" --description="Details about what was found" -p 1 --deps discovered-from:<parent-id>`
6. **Complete**: `bd close <id> --reason "Done"`

Every code change should trace back to a bead — this creates a full paper trail for session history, retros, and handoffs.

### Sync

This repo is in beads' **JSONL mode** (bd 1.0.4): `.beads/issues.jsonl` is the only bead store in git, and the one source of truth. There is deliberately no Dolt remote and no `refs/dolt/data` on origin.

- **Auto-export:** every `bd` mutation writes `.beads/issues.jsonl` and stages it (at most once a minute); the pre-commit hook flushes it, so commits carry current state.
- **Auto-import:** after `git pull` brings a newer `issues.jsonl`, the next `bd` command imports it.
- **Hooks:** the shims live in `.beads/hooks/` (tracked) with `core.hooksPath` set to `.beads/hooks`, relative, so a worktree runs them once its branch contains them (from a431890; merge main into older branches). `bd hooks install --force --beads` refreshes them.
- **Never run `bd dolt push`, or add a Dolt remote, here.** A fresh clone's `bd bootstrap` restores from `refs/dolt/data` or `.beads/backup/*.jsonl` ahead of the JSONL, so either one coming back would load stale beads and then overwrite the tracked JSONL with them. `.beads/backup/` stays untracked for the same reason.

```bash
# Session start
git pull
bd ready

# Session end: commit and push (the hooks stage issues.jsonl)
git commit -m "your message"
git push
```

**Check a mutation stuck:** re-read it with `bd show <id>` in a separate call. If it didn't, `bd export -o .beads/issues.jsonl` (`-o` is required: bare `bd export` goes to stdout), then `git add .beads/issues.jsonl`.

### Important Rules

- ✅ Use bd for ALL task tracking
- ✅ Always use `--json` flag for programmatic use
- ✅ Link discovered work with `discovered-from` dependencies
- ✅ Check `bd ready` before asking "what should I work on?"
- ❌ Do NOT create markdown TODO lists
- ❌ Do NOT use external issue trackers
- ❌ Do NOT duplicate tracking systems

For more details, see README.md and docs/QUICKSTART.md.

## Landing the Plane (Session Completion)

**When ending a work session**, you MUST complete ALL steps below. Work is NOT complete until `git push` succeeds.

**MANDATORY WORKFLOW:**

1. **File issues for remaining work** - Create issues for anything that needs follow-up
2. **Run quality gates** (if code changed) - Tests, linters, builds
3. **Update issue status** - Close finished work, update in-progress items
4. **PUSH TO REMOTE** - This is MANDATORY:
   ```bash
   git pull --rebase
   git commit -m "sync beads state" --allow-empty
   git push
   git status  # MUST show "up to date with origin"
   ```
5. **Clean up** - Clear stashes, prune remote branches
6. **Verify** - All changes committed AND pushed
7. **Hand off** - Provide context for next session

**CRITICAL RULES:**
- Work is NOT complete until `git push` succeeds
- NEVER stop before pushing - that leaves work stranded locally
- NEVER say "ready to push when you are" - YOU must push
- If push fails, resolve and retry until it succeeds

<!-- END BEADS INTEGRATION -->
