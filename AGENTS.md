# Agent Instructions

This repo has no issue tracker. Bob retired beads here on 2026-12-23; don't set it up again. The plugins still support beads for repos that use it.

## Dark Matter releases (Codex and Claude)

When landing a change, capture the previous remote main SHA before the push or GitHub merge. After it lands, fetch origin and compare that SHA with the actual new remote main, including fast-forwards and squashes. Use the full range, not only the final commit.

```sh
git fetch origin main
SHA=$(git rev-parse FETCH_HEAD)
git diff --name-only "$BEFORE" "$SHA" -- plugins/ .claude-plugin/
```

A successful empty diff needs no rollout. Feature branch pushes alone never trigger installation. If the baseline is missing, recover it from the merge event or last verified release. A failed comparison is unresolved.

For any plugin or catalog change, the merge owner automatically runs **dm-work:plugin-propagation** for Codex and Claude on both the laptop and Grizz. Bob has authorized routine updates and coordination with the Grizz session. Do not wait for a separate request. Follow the [landed skill](plugins/workflow/skills/plugin-propagation/SKILL.md) even when updating the skill itself.

A release is not done until both hosts verify the same SHA and matching plugin receipts. Record blockers and retry the missing checks if a host is offline. Report the merge and rollout separately.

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
