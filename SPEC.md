# probe-basecamp — Spec

**Status:** Goals defined. Technical details pending platform research (see TASKS.md).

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
- Exportable report — dump all findings to a file

## What It Is Not

- Not a production module shipped to users
- Not a replacement for upstream documentation
- Not built inside logos-notes repo

---

## Details (to be filled by Fergie after platform research)

- Architecture and plugin pattern — verify current recommended approach against Basecamp commits
- Specific APIs and methods — verify against current AppImage, not prior plans
- Build setup — verify against current SDK and nix environment
- Blockers — check status of [logos-co/logos-basecamp#141](https://github.com/logos-co/logos-basecamp/issues/141) and any related issues

Prior plan in `~/logos-notes/docs/plans/probe-first-appimage-compat.md` — treat as input, not ground truth. Verify every technical claim before using.
