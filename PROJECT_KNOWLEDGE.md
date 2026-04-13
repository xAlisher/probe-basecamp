# probe-basecamp — Project Knowledge

Accumulated lessons from working in this repo. Updated after every retro.

---

## Platform (Basecamp 0.2.0)

### Plugin scaffold (ui_qml)

- Install path: `~/.local/share/Logos/LogosBasecamp/plugins/<name>_ui/`
- Required files: `manifest.json`, `metadata.json`, `Main.qml`
- `"view"` (not `"main"`) is the QML entry point in 0.2.0
- `"main": {}` must be empty object; `"dependencies": []` must be explicit
- `"icon": ""` — leave empty if no asset; mismatched icon paths cause silent load failure
- See `docs/skills/qml-only-plugin-scaffold.md` for full template

### IPC error strings — do not confuse

- `{"error":"Invalid response"}` — module reachable but method name is wrong (or unrecognised call)
- `{"error":"Module not connected"}` — module not running/spawned
- These are NOT interchangeable. Never claim "module not connected" from `"Invalid response"` alone
- See `docs/skills/ipc-error-strings.md` for calibration procedure

### Known wrong method names (0.2.0)

- `capability_module.getModuleStatus` → `{"error":"Invalid response"}` (not a valid method)
- `notes.isInitialized` → `{"error":"Invalid response"}` (unconfirmed — may be method name or connection issue)
- Use `lm <plugin.so>` to discover actual method names before assuming

### QML sandbox restrictions

- No `Logos.Theme` / `Logos.Controls` — hardcode hex palette
- No `QtGraphicalEffects` — ColorOverlay causes blank screen
- No `FileDialog`, no file I/O from QML
- Clipboard export: hidden `TextEdit` + `.selectAll()` + `.copy()`
- Log pane: `TextEdit { readOnly: true; selectByMouse: true }` (not `Text`)
- Auto-scroll: track `Flickable.contentY` in `onTextChanged`

### logos.callModule — always wrap in try-catch

```qml
function callProbe(module, method) {
    try {
        var result = logos.callModule(module, method, [])
        appendLog(module + "." + method + " → " + (result !== "" ? result : "(empty response)"))
    } catch (e) {
        appendLog(module + "." + method + " → ERROR: " + e)
    }
}
```

Startup status probe must also wrap the full call — not just JSON.parse.

---

## Process

### tmux-bridge — never chain with &&

`tmux send-keys -t <pane> "message" && tmux send-keys -t <pane> Enter` — the Enter silently fails.
Always send Enter as a separate command after verifying text landed.

### Builder-auditor handoff — after every commit, not just at end

Post GitHub comment + tmux ping after every implementation commit. Not only after the full issue is done.

### Platform claims require evidence

`{"error":"Invalid response"}` does not confirm a module is not running.
Cross-check with `ps aux | grep logos_host` and known error string before recording platform conclusions.
The probe exists to prevent exactly this — use it.
