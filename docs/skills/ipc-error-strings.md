# Skill: IPC Error String Calibration

Verified 2026-04-13 against AppImage 0.2.0.

## Problem

`logos.callModule()` returns different error strings depending on the failure mode.
Confusing these leads to wrong platform conclusions.

## Known error strings (tested)

| Error | Meaning |
|---|---|
| `{"error":"Invalid response"}` | Module IS reachable via IPC but method name is wrong, OR module bridge returns this for unrecognised calls |
| `{"error":"Module not connected"}` | Documented in halt.md — module not running/spawned (expected from LogosQmlBridge) |

**Important:** These are NOT interchangeable. Getting `{"error":"Invalid response"}` does NOT confirm the module is not running — it may mean the module is connected but the method name is wrong.

## Calibration procedure

Before drawing conclusions from IPC errors:

1. Verify method names via `lm <module_plugin.so>` — shows actual exported methods
2. Test a confirmed-not-running module to observe what "Module not connected" looks like in current AppImage version
3. Cross-check ps output: `ps aux | grep logos_host` — if module process absent, module is definitely not connected

## What we know is wrong (Basecamp 0.2.0)

- `capability_module.getModuleStatus` → `{"error":"Invalid response"}` — not a valid method
- `notes.isInitialized` → `{"error":"Invalid response"}` — not confirmed; may be method name or connection issue

## Rule

Never claim a module is "not connected" based on `{"error":"Invalid response"}` alone.
Only `{"error":"Module not connected"}` or absence of logos_host process confirms not-connected state.
