# Tasks

## Active

### [ ] Research and complete SPEC.md

**Goal:** Fill in the technical details of SPEC.md grounded in current Basecamp state — not derived from prior plans or assumptions.

**Steps:**
1. Run Platform State Check (`~/basecamp-skills/ecosystem.md` Pre-Issue Research Checklist)
2. Check [logos-co/logos-basecamp#141](https://github.com/logos-co/logos-basecamp/issues/141) status — is dependency auto-loading fixed? This determines if probe can be built and tested now
3. Read `~/logos-notes/docs/plans/probe-first-appimage-compat.md` — existing detailed plan. Treat as input, not ground truth
4. Check current AppImage for recommended plugin patterns — what does the latest embedded reference module use?
5. Verify every technical claim from the prior plan against current Basecamp commits and known issues
6. Fill in SPEC.md: architecture, specific APIs, build setup, decision gate, current blockers
7. Flag anything that has changed since the prior plan was written

**Output:** SPEC.md with details section completed. All technical claims verified against current state.

**Reference:** `~/logos-notes/halt.md` — last known blocker context
