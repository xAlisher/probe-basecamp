# probe-basecamp — Spec

**Status:** Complete. Verified against Basecamp 0.2.0 (2026-04-13).

---

## Goal

A diagnostic Logos Basecamp module. Replace manual shell spelunking (`ps aux`, `nm -D`, `ls /tmp/.mount_*`) with a module that reports what Basecamp actually sees at runtime.

## Problems It Solves

- Unknown platform state during debugging (which modules loaded? which paths? which versions?)
- IPC health unknown until something fails
- Every debugging session re-derives the same platform facts from scratch

## What It Should Expose

- Current AppImage version and SDK info
- Which plugins and modules Basecamp actually sees as installed
- IPC health — can it reach capability_module, package_manager, notes?
- Exportable report — copy all findings to clipboard (QML sandbox blocks file I/O; user pastes to file)

## What It Is Not

- Not a production module shipped to users
- Not a replacement for upstream documentation
- Not built inside logos-notes repo

---

## Details

*Verified against Basecamp 0.2.0 (AppImage Apr 9 2026), skills from `~/basecamp-skills` branch `experiment/initial-import`.*

### Architecture

**Plugin type: `ui_qml` — QML-only, no C++ backend.**

The prior plan proposed `type: "ui"` (IComponent / tictactoe-style QWidget). That pattern is **deprecated** as of 2026-04-11. Do not build on it.

Current reference: `counter_qml` (embedded in every AppImage). QML-only, calls modules via `logos.callModule()`.

```
probe-basecamp/
  plugins/
    probe_ui/
      manifest.json       — type: "ui_qml", view: "Main.qml", main: {}
      metadata.json
      Main.qml            — buttons + log pane
  flake.nix               — nix build (if needed for LGX)
```

No C++ plugin. No CMakeLists.txt needed for the UI. Just QML + manifests.

### Specific APIs

All IPC from QML via `logos.callModule(module, method, args)` — synchronous, returns JSON string.

| Button | Call | Success indicator |
|--------|------|-------------------|
| Ping capability_module | `logos.callModule("capability_module", "getModuleStatus", [])` | Any JSON response |
| List installed modules | `logos.callModule("package_manager", "getInstalledModules", [])` | JSON list |
| Test notes IPC | `logos.callModule("notes", "isInitialized", [])` | `"true"` or `"false"` |
| Test dependency loading | Load notes_ui with `dependencies: ["notes"]` and observe | Notes spawns before QML |

QML sandbox restrictions (verified, apply to probe):
- No `Logos.Theme` / `Logos.Controls` — hardcode hex colors
- No `QtGraphicalEffects` — ColorOverlay causes blank screen
- Use `TextEdit { readOnly: true; selectByMouse: true }` for log pane (selectable)
- Clipboard export: hidden `TextEdit` + `.copy()` (no native `Clipboard.setText()`)

### Manifest Format (0.2.0)

```json
{
  "name": "probe_ui",
  "type": "ui_qml",
  "view": "Main.qml",
  "main": {},
  "manifestVersion": "0.2.0",
  "dependencies": []
}
```

Critical: `"view"` (not `"main"`) for the QML entry point. `"main": {}` must be empty object. `"manifestVersion": "0.2.0"` required.

### Install Path

```
~/.local/share/Logos/LogosBasecamp/plugins/probe_ui/
```

User plugins dir confirmed as `~/.local/share/Logos/LogosBasecamp/plugins/` from platform-module-structure skill. Verify once against running AppImage:
```bash
grep -r setUserUiPluginsDirectory ~/logos-app/src/
```

### Build Setup

QML-only: no compile step. Install by copying files to user plugins dir.

For LGX distribution (later, not needed for dev):
```bash
nix bundle --bundler github:logos-co/nix-bundle-lgx#portable .#ui
```

### Canary Verification

Before debugging probe's own load, confirm sidebar works at all:
1. Launch Basecamp
2. Check that `counter_qml` appears in sidebar
3. If `counter_qml` present but probe missing → wrong path or manifest format
4. If `counter_qml` missing → sidebar/discovery broken (Basecamp issue)

Also kill ghost IPC dirs before every launch:
```bash
cd /tmp && ls | grep "^logos_" | xargs rm -rf
pkill -f logos && sleep 1
```

### Blockers

**[logos-co/logos-basecamp#141](https://github.com/logos-co/logos-basecamp/issues/141) — open, no response (as of 2026-04-13).**

Dependency auto-loading broken for user-installed `ui_qml` modules. Notes never spawns when listed in `dependencies`.

**Impact on probe:** Probe itself has `"dependencies": []` — loads independently. Not blocked.

What IS blocked: the "test dependency loading" button. `logos.callModule("notes", ...)` returns `{"error": "Module not connected"}` until #141 is fixed.

**Decision:** Build probe now. It validates capability_module + package_manager IPC and its own manifest/load path. The notes IPC button returns a known error — that's still useful data, not bad data.

### Decision Gate (updated)

| Probe result | Interpretation |
|---|---|
| Probe loads in sidebar | Manifest correct, user plugins dir confirmed |
| capability_module responds | AppImage IPC pipeline healthy |
| package_manager lists modules | Package manager healthy |
| notes returns "Module not connected" | Expected — #141 blocking; not probe's bug |
| notes returns any response | #141 may be fixed — retest |
| Probe missing from sidebar, counter_qml present | Check manifest format or install path |
| Probe crashes on load | QML syntax error or sandbox violation |

### What Changed Since Prior Plan

| Claim in prior plan | Current state |
|---|---|
| Build as `type: "ui"` IComponent (tictactoe-style) | **Stale** — `type: "ui"` deprecated |
| Mirror tictactoe_ui exactly | **Stale** — reference is now `counter_qml` |
| Include paths from tictactoe nix store | **Not needed** — QML-only, no C++ |
| Probe gives bad data until #141 fixed | **Partially wrong** — probe loads independently; IPC to AppImage built-ins works now |
| `initLogos` / IComponent contract | **Not applicable** — QML-only has no C++ plugin contract |
