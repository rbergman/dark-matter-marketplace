# Dark Matter Marketplace - Claude Instructions

## Plugin Version Bumps

**Always bump plugin versions when making changes.**

When modifying any plugin content (skills, commands, agents, references):

1. Find the plugin's `plugin.json`:
   ```
   plugins/<plugin-name>/.claude-plugin/plugin.json
   ```

2. Bump the version using semver:
   - **Patch** (0.1.0 → 0.1.1): Bug fixes, typo corrections, minor clarifications
   - **Minor** (0.1.0 → 0.2.0): New skills/commands, significant content changes
   - **Major** (0.1.0 → 1.0.0): Breaking changes, major restructuring

Follow [Dark Matter releases in AGENTS.md](AGENTS.md#dark-matter-releases-codex-and-claude) for every main landing. Run **dm-work:plugin-propagation** on both Macs for plugin updates without a separate prompt.

## Plugin Structure

```
plugins/<name>/
├── .claude-plugin/
│   └── plugin.json      # Name, version, description
├── skills/              # SKILL.md files (auto-invoked)
│   └── <skill>/
│       └── references/  # Optional, SHIPS with the plugin
├── commands/            # Slash commands
├── agents/              # Subagent definitions
└── hooks/               # Event hooks
```

**References — what ships and what doesn't:**

- `plugins/<plugin>/skills/<skill>/references/` — **ships** with the plugin. Use this when a skill or command needs to load reference content at runtime. Accessible to the skill via `references/<file>.md` (relative) or `${CLAUDE_PLUGIN_ROOT}/skills/<skill>/references/<file>.md`.
- `/references/` at the marketplace root — **does NOT ship**. Human-facing repo docs only. Never link from a SKILL.md or command.md into this directory; if content is needed at runtime, move it under the appropriate skill.

## Cross-References

When skills reference each other, use the format:
- **skill-name** - Brief description

Example: "See the **mise** skill for version management setup."

## Development Workflow

- Add skills in the owning plugin and update its README table. When moving a skill, bump both plugins and repair callers.
- Register or remove plugins in `.claude-plugin/marketplace.json`. Keep the propagation verifier’s expected catalog and tests aligned with intentional membership changes. Confirm install or removal scope separately from routine updates.
- For a removal, check callers, remove the entry and update the README. Preserve user settings and use the shared release workflow above.

## Conventions

- Skills use SKILL.md with YAML frontmatter (`name`, `description`)
- Commands use markdown with YAML frontmatter (`description`, `argument-hint`)
- Keep skills focused - one concept per skill
- Include "Related skills" section when appropriate
