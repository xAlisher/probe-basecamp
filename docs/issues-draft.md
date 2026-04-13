# GitHub Issues Draft — probe-basecamp

---

## Issue 1 — Epic: Build probe-basecamp

**Title:** Epic: Build probe-basecamp — diagnostic ui_qml plugin

**Body:**
A diagnostic Logos Basecamp module. Replace shell spelunking with a plugin that reports what Basecamp sees at runtime — buttons-and-output.

Spec: SPEC.md (master 6e2188a). Target: Basecamp 0.2.0 (AppImage Apr 9 2026).

**Architecture:**
- `ui_qml`, QML-only, no C++ backend
- Reference: `counter_qml` (embedded in AppImage)
- IPC: `logos.callModule()` from QML
- Install: `~/.local/share/Logos/LogosBasecamp/plugins/probe_ui/`

**Subissues:** #2 Scaffold · #3 Probe buttons + log · #4 Integration test

**Blocker:** logos-co/logos-basecamp#141 — does NOT block probe (no dependencies field). Notes IPC button returns expected "Module not connected" until upstream fixes it.

**Protocol:** Builder: Fergie · Auditor: Senty · Senty reviews #2–#4 before implementation starts.

---

## Issue 2 — Scaffold plugin structure

**Title:** Scaffold probe_ui plugin structure (manifest + metadata + QML skeleton)

**Body:**
Part of epic #1.

**Goal:** Get `probe_ui` showing in the Basecamp sidebar.

**Files to create:**
```
plugins/probe_ui/
  manifest.json      — type: "ui_qml", view: "Main.qml", main: {}, manifestVersion: "0.2.0"
  metadata.json      — name, version, icon
  Main.qml           — minimal Rectangle with "probe_ui loaded" text
```

**Steps:**
1. Create manifest.json per 0.2.0 format (verify against counter_qml embedded in AppImage)
2. Create metadata.json
3. Create minimal Main.qml (just a label — no IPC yet)
4. Install to `~/.local/share/Logos/LogosBasecamp/plugins/probe_ui/`
5. Canary check: confirm `counter_qml` visible before checking probe
6. Confirm `probe_ui` appears in sidebar

**Success criteria:** probe_ui visible in sidebar alongside counter_qml.

**Assumptions:**
| Assumption | Verify | Break condition |
|---|---|---|
| User plugins dir is `~/.local/share/Logos/LogosBasecamp/plugins/` | `grep -r setUserUiPluginsDirectory ~/logos-app/src/` | Probe missing from sidebar despite manifest OK |
| 0.2.0 manifest format is still current | `cat /tmp/.mount_logos-*/usr/plugins/counter_qml/manifest.json` | Plugin doesn't appear |

**Silent failure modes:**
- Wrong manifest format → plugin silently missing (no error)
- Wrong install path → plugin silently missing
- Stale Basecamp process → ghost state

---

## Issue 3 — Implement probe buttons + log pane

**Title:** Implement probe UI — IPC buttons and log pane

**Body:**
Part of epic #1. Depends on #2 (scaffold complete, probe loading in sidebar).

**Goal:** Working probe with all IPC buttons and a scrollable log.

**Components:**
- Status row: "LogosAPI connected / not connected" (based on first callModule response)
- `[Ping capability_module]` → `logos.callModule("capability_module", "getModuleStatus", [])`
- `[List installed modules]` → `logos.callModule("package_manager", "getInstalledModules", [])`
- `[Test notes IPC]` → `logos.callModule("notes", "isInitialized", [])` — expected to return error until #141 fixed
- `[Clear log]`
- `[Copy log]` — clipboard via hidden TextEdit + `.copy()`
- Log pane: `TextEdit { readOnly: true; selectByMouse: true }` — timestamped results

**QML sandbox notes (apply during implementation):**
- No `Logos.Theme` / `Logos.Controls` — hardcode hex palette
- No `QtGraphicalEffects` — ColorOverlay causes blank screen
- Use ListView or ScrollView for log, not Repeater (blank screen risk)

**Success criteria:** All buttons callable, results appear in log, log copyable to clipboard.

---

## Issue 4 — Integration test: full decision gate run

**Title:** Integration test — run probe decision gate and document findings

**Body:**
Part of epic #1. Depends on #3 (all buttons implemented).

**Goal:** Run every button, record results against the decision gate table in SPEC.md.

**Decision gate (from SPEC.md):**
| Result | Interpretation |
|---|---|
| Probe loads in sidebar | Manifest correct, install path confirmed |
| capability_module responds | AppImage IPC pipeline healthy |
| package_manager lists modules | Package manager healthy |
| notes returns "Module not connected" | Expected — logos-co/logos-basecamp#141 blocking |
| notes returns any response | #141 may be fixed — update ecosystem.md |
| Probe missing from sidebar (counter_qml present) | Manifest format or install path wrong |

**Output:** Comment on this issue with observed results for each row. Update `~/basecamp-skills/ecosystem.md` if new AppImage state discovered.

**Success criteria:** All non-blocked buttons return responses. Findings documented.

---
