# Skill: QML-Only ui_qml Plugin Scaffold (Basecamp 0.2.0)

Verified 2026-04-13 against AppImage 0.2.0.

## Minimal file set

```
plugins/<name>_ui/
  manifest.json
  metadata.json
  Main.qml
```

## manifest.json (required fields)

```json
{
  "name": "probe_ui",
  "version": "0.1.0",
  "type": "ui_qml",
  "view": "Main.qml",
  "main": {},
  "manifestVersion": "0.2.0",
  "dependencies": [],
  "icon": ""
}
```

**Critical:**
- `"view"` not `"main"` for the QML entry point
- `"main": {}` must be empty object
- `"dependencies": []` must be explicit — prevents unexpected dependency auto-loading
- `"icon": ""` — leave empty if no asset exists; mismatched or missing icon paths cause silent load failures

## metadata.json

```json
{
  "name": "probe_ui",
  "version": "0.1.0",
  "view": "Main.qml",
  "icon": ""
}
```

Icon path must match manifest.json exactly (or both empty).

## Install path (AppImage/portable build)

```
~/.local/share/Logos/LogosBasecamp/plugins/<name>_ui/
```

Confirmed from `LogosBasecampPaths::pluginsDirectory()` in logos-app source.

## Canary check before debugging own plugin

1. Launch Basecamp
2. Confirm `counter_qml` visible in sidebar
3. If `counter_qml` missing → sidebar/discovery broken, not your plugin
4. If `counter_qml` present but yours missing → manifest format or install path

## Kill sequence before relaunch

```bash
cd /tmp && ls | grep "^logos_" | xargs -r rm -rf
pkill -f logos
ps aux | grep logos | grep -v grep | wc -l  # must be 0
```
