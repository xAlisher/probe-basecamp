# Tasks

## Completed

### [x] Research and complete SPEC.md
Completed 2026-04-13. Verified against Basecamp 0.2.0. See SPEC.md.

### [x] Build probe_ui plugin (Epic #1)
Completed 2026-04-13. Merged PR #5. Issues #2, #3, #4 closed.
- Scaffold: manifest.json (0.2.0), metadata.json, Main.qml
- IPC buttons: capability_module, package_manager, notes
- LogosAPI status row, timestamped log, clipboard export
- Verified: sidebar load ✅, IPC ✅, clipboard ✅

### [x] Follow-ups: method calibration + IPC error strings (#6, #7)
Completed 2026-04-13. Epic #1 closed.
- #6: capability_module.requestModule is state-changing — removed from probe_ui
- #7: {"error":"Invalid response"} confirmed universal for all failed callModule calls
- Runtime test on pre-release-ce48695-139: all 3 buttons work, getInstalledModules returns full module list
- New finding: callModule blocks UI thread ~20s on timeout in ce48695+

## Active

_(none)_
