# probe-basecamp

Diagnostic ui_qml plugin for [Logos Basecamp](https://github.com/logos-co/logos-basecamp). Replaces shell spelunking with a sidebar panel that shows what Basecamp actually sees at runtime.

**Not a production module.** A developer tool for debugging platform state during module development.

## What it does

- Shows LogosAPI connection status on load
- Lists all installed modules via `package_manager.getInstalledModules`
- Probes `notes.isInitialized` IPC health
- Probes a nonexistent module (`nonexistent_xyzzy.ping`) to calibrate error strings
- Timestamped log pane — copy full report to clipboard

## What it doesn't do

Does not modify Basecamp state. Read-only probes only. See `CODEX.md`.

## Install

Requires Logos Basecamp `pre-release-ce48695-139` or later.

```bash
cp -r plugins/probe_ui ~/.local/share/Logos/LogosBasecamp/plugins/
echo -n "linux-amd64" > ~/.local/share/Logos/LogosBasecamp/plugins/probe_ui/variant
```

Launch Basecamp — `probe` appears in the sidebar.

## Runtime behaviour

`logos.callModule` to a disconnected module blocks the UI thread ~20 seconds before returning `{"error":"Invalid response"}`. This is a platform behaviour, not a bug. All failed calls return the same error regardless of failure mode (not installed, not running, wrong method, wrong args).

## Structure

```
plugins/
  probe_ui/
    manifest.json    — type: ui_qml, manifestVersion: 0.2.0
    metadata.json
    Main.qml         — buttons, log pane, clipboard export
docs/
  skills/            — probe-specific knowledge (platform skills → ~/basecamp-skills)
  retro-log.md       — inline session captures, cleared after each retro
SPEC.md              — goals, architecture decisions, API table
CODEX.md             — audit rules (diagnostic-only constraint)
PROJECT_KNOWLEDGE.md — lessons learned, platform gotchas
```

## Platform knowledge

Platform-level Basecamp knowledge (IPC patterns, manifest format, AppImage management, plugin discovery) lives in `~/basecamp-skills/skills/`, not here.
