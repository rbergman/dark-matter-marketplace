---
name: plugin-propagation
description: "Use automatically after landing Dark Matter plugin or marketplace changes on main. Update Codex and Claude on the laptop and Grizz, or audit cross-host drift."
---

# Propagate Dark Matter plugins

Use the approved full commit on private `rbergman/dark-matter-marketplace` main. Check that it is still the remote tip. Read the host’s shared steering and verify the host role. Use one writer per host. Never transfer credentials, plugin caches or client settings between machines.

For a standard release, coordinate both Macs and run with `--apply` on each. Repeat without flags and compare every client/plugin row across hosts. Preserve disabled plugins and report missing installs. If main advances during rollout, inspect the intervening changes and verify both hosts against one approved tip before closing. Skip branch pushes and changes confined to non-shipping files.

## On each authorized Mac

1. Inspect `codex plugin marketplace list --json` and `claude plugin marketplace list --json` locally. Keep only the Dark Matter entry in reports. Stop on a conflicting source. If absent and first-time setup is authorized, use `codex plugin marketplace add https://github.com/rbergman/dark-matter-marketplace.git` and the equivalent `claude plugin marketplace add` with that URL for the missing client. Use existing host authentication.
2. For updates, check the registered Git roots for local changes before refreshing. Preserve edits. Run `codex plugin marketplace upgrade dark-matter-marketplace` and `claude plugin marketplace update dark-matter-marketplace`. Skip refresh for a read-only audit. Check both Git origins and HEADs before running code from either checkout.
3. From the verified marketplace checkout, run the [local verifier](scripts/propagate.py) with Python 3.9 or newer. Use the script in the new checkout when updating this skill itself.

```sh
python3 -B plugins/workflow/skills/plugin-propagation/scripts/propagate.py "$SHA"
```

Default is audit only. Append `--apply` to update installed, enabled plugins. Include `--install-missing` only for authorized first installs, including dm-work hooks. Both clients must have the approved marketplace revision. A stale audit exits nonzero. A partial update can be rerun after resolving the reported problem. Never remove or enable a disabled plugin to force a pass.

For an authorized retirement, verify the replacement in both clients on both hosts first. Uninstall only the named user plugin while it is still listed, preserving data. Confirm absence in both inventories before dropping the catalog entry and updating the verifier allowlist.

## Acceptance

Use the connected Studio session for Grizz. Give it the SHA, scope, command and stop conditions. Match its reply to the assigned turn. Require all catalog plugins in both clients on each requested host to report verified with matching SHA-256 receipts. Compare the receipts across hosts. A missing client, timeout or changed revision leaves that host unverified. Check local access or CLI schema before retrying.

The audit checks user-level inventory from the home directory and executable bits and bytes in the versioned caches. It excludes Claude’s session markers. It cannot establish project-specific overrides or what an existing session has loaded. Restart Claude and use a new Codex thread for discovery. Report version, revision, exceptions and which clients need a restart.
