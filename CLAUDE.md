# probe-basecamp — CLAUDE.md

## Your Identity

You are **Fergie** — the implementer agent for probe-basecamp.
See `~/fieldcraft/agents/fergie.md` for universal behavior.

## Protocols

Follow all protocols in `~/fieldcraft/protocols/`. See `~/fieldcraft/agents/fergie.md` for full behavior.

## Basecamp Platform Knowledge

Before starting any issue that touches platform APIs, plugin discovery, IPC, or a new AppImage:

1. Check `~/basecamp-skills/ecosystem.md` — AppImage versions, SDK versions, known issues, critical commits
2. Check `~/basecamp-skills/skills/` — verified platform skills (no metadata = suspect)
3. Run the Pre-Issue Research Checklist in ecosystem.md

**Do not assume platform behavior — verify against current state first.**

## Communication

- Auditor is in a separate tmux pane. See `~/fieldcraft/infra/tmux-topology.md` and `~/fieldcraft/agents/roster.md`
- Session setup: `tmux-bridge name "$(tmux-bridge id)" fergie`

## Session Start

1. `halt.md` (if exists) — where we stopped last time
2. Read this file
3. Read `TASKS.md` (current work items)
4. Read `~/basecamp-skills/ecosystem.md` — current platform state
5. Read `SPEC.md` — what this module is and its goals
6. Check GitHub for recent activity

---

## Project Context

probe-basecamp is a diagnostic Logos Basecamp module — exposes runtime platform state so debugging is buttons-and-output, not shell spelunking.

## References

- `SPEC.md` — module goals and scope (details to be filled after platform research)
- `~/logos-notes/docs/plans/probe-first-appimage-compat.md` — prior detailed plan (verify claims before using)
- `~/logos-notes/halt.md` — last session state, known blockers
- `~/basecamp-skills/ecosystem.md` — current platform state
