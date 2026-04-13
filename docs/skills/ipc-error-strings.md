# Skill: IPC Error String Calibration

Verified 2026-04-13 against AppImage 0.2.0.

## Confirmed finding (2026-04-13)

**`{"error":"Invalid response"}` is the universal error for ALL failed logos.callModule calls in Basecamp 0.2.0.**

This includes:
- Module not installed / not running
- Module installed but not connected (IPC not established)
- Module connected but method name wrong
- Module connected but args format wrong

**`{"error":"Module not connected"}` — documented in halt.md but NOT observed in 0.2.0 testing.** Either outdated, version-specific, or never actually emitted by LogosQmlBridge in current AppImage.

## Calibration test (confirmed)

```
nonexistent_xyzzy.ping → {"error":"Invalid response"}
notes.isInitialized    → {"error":"Invalid response"}   (notes not running)
capability_module.requestModule → {"error":"Invalid response"}  (valid method, still errors)
```

All return the same string regardless of failure mode.

## Implication

You cannot distinguish "module not connected" from "wrong method name" from error strings alone in Basecamp 0.2.0. Use `ps aux | grep logos_host` to confirm whether the module process is running — that is the only reliable signal for connection state.

## Rule

Never claim a specific failure mode (not connected / wrong method / wrong args) based on `{"error":"Invalid response"}` alone. Always cross-check with ps to confirm process state.

## capability_module via logos.callModule

`logos.callModule("capability_module", "requestModule", [...])` returns `{"error":"Invalid response"}` even though `lm` confirms `requestModule` is a valid method. Possible causes:
- QML bridge does not route calls to capability_module via standard invokable path
- capability_module requires module-to-module auth not available from QML context
- Args format wrong (expects different types)

Status: unresolved. capability_module is not reliably probeable via QML's logos.callModule.

## New finding — callModule blocks UI thread on timeout (pre-release-ce48695-139)

In AppImage `pre-release-ce48695-139` (Apr 10), `logos.callModule` to a disconnected module blocks the QML UI thread for ~20 seconds before returning `{"error":"Invalid response"}`. In older AppImages it returned instantly.

**Impact on probe_ui:** Buttons appear frozen; queued clicks all fire together on unfreeze. Not a probe bug — platform behavior change.

**Mitigation:** No workaround available (callModule is synchronous-only in QML bridge). Document as known behavior. Consider adding a "loading" state indicator in future.
