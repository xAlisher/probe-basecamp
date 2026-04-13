# Retro Log

Raw inline captures — synthesized via `/retro` into PROJECT_KNOWLEDGE.md and fieldcraft protocols.

<!-- cleared after retro 2026-04-13 -->
## Week of 2026-04-13

### Fails
- [process] `/retro` is not a registered skill in this Claude Code instance — running it as a slash command returns "Unknown skill". Root cause: the retro-after-merge protocol assumes `/retro` is a registered skill, but it was never added to the skills registry. Workaround: run retro manually by reading retro-log.md and synthesizing outputs directly.
