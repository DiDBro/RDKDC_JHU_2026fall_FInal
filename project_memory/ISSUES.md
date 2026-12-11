# Unresolved Issues, Ambiguities, and Blockers

> Record unresolved problems, missing information, and ambiguities here.
> Never assume missing frame definitions, robot dimensions, joint ordering, tool offsets, safety thresholds, or course rules.

---

## ISS-001 — Project Specification PDF Not Yet Parsed

- **Severity**: High
- **Status**: RESOLVED (2026-12-11, S002)
- **Resolution**: `FinalProject_RDKDC_2026F.pdf` (6 pages) was inspected locally (`VER-004`) via `pdfinfo`, `pdftotext`, and rendered PNG visual verification (in external scratch directory, never uploaded to external services). Extracted requirements and ambiguities are documented in `project_memory/REQUIREMENTS.md`.

---

## ISS-002 — No Git Repository Initialized

- **Severity**: Medium
- **Status**: RESOLVED (2026-12-11, S002)
- **Resolution**: Student authorized local Git initialization in Phase 1. Verified no parent repo, created `.gitignore` excluding restricted course materials, credentials, private AI transcripts, and temp/build files, and recorded initial checkpoint commit `c98c178` with zero remotes configured (`VER-003`, `DEC-002`).

---

## ISS-003 — MATLAB, ROS 2, RViz, and UR5(e) Environment Uninspected

- **Severity**: High (Blocker for simulation & testing)
- **Status**: OPEN
- **Logged**: 2026-12-11 (S001); reaffirmed in S002
- **Details**: Development environment has not yet been inspected for MATLAB version/toolboxes, ROS 2 distribution, workspace paths, RViz launch files, or UR5/UR5e packages.
- **Next Action**: Run read-only environment inspection (`TASK-004`) in the next phase and record verified tool versions/paths under `environment/`.

---

## ISS-004 — Prior Lab/HW Code, Starter APIs (`ur_interface`, `urInvKin.m`), and Lab Logistics Not Yet Located

- **Severity**: High (Blocker for implementation & simulation)
- **Status**: OPEN (Partially investigated in S002)
- **Logged**: 2026-12-11 (S001); updated in S002
- **Details**: Read-only scan of the accessible workspace (`VER-005`, `project_memory/RESOURCE_INVENTORY.md`) confirmed that none of the following exist inside `/home/ubuntu/DDBRO/RDKDC/Final_project`:
  - `ur_interface` API (referenced Page 3)
  - `urInvKin.m` / `ur5InvKin.m` (referenced Pages 3–5)
  - Lab 3 UR5e link dimensions & FK-vs-IK Test Function (referenced Page 4)
  - Student's prior Resolved-Rate Control, Forward Kinematics, and Jacobian MATLAB code (referenced Pages 1, 4)
  - Ryan Keating (2014) UR5 IK paper `[1]` (referenced Page 4, 6)
  - ROS 2 / RViz configuration files
  - *Note*: Do NOT assume these files do not exist elsewhere; they likely reside outside this sandboxed directory (e.g., prior lab folders, ROS 2 workspace, lab workstation, or Canvas).
- **Next Action**: Student to confirm where prior lab/HW files and instructor packages reside and authorize how/where to reference or stage them, plus confirm robot variant (`ur5` vs. `ur5e`) and team/demo details.

---

## ISS-005 — Platform-Level Transcript Export Confirmation Pending for S001 & S002

- **Severity**: Medium (Required for PDF report submission per `REQ-AI-02`)
- **Status**: OPEN
- **Logged**: 2026-12-11 (S001); expanded in S002
- **Details**: `FinalProject_RDKDC_2026F.pdf` Page 1 explicitly requires submitting **all AI prompts and AI answers as a PDF** in the project report submission (`REQ-AI-02`). `ai_records/S001_2026-12-11.md` and `ai_records/S002_2026-12-11.md` record verbatim prompts, tool logs, and modified files, but the rendered final agent response of each turn requires student verification or client UI export before archival can be marked 100% complete.
- **Next Action**: Student to verify/append final agent responses or export full chat transcripts into `ai_records/` and update `ai_records/SESSION_INDEX.md`.

---

## ISS-006 — Specification Ambiguities & Inconsistencies in `FinalProject_RDKDC_2026F.pdf`

- **Severity**: High (Affects control scope, hardware setup, and report formatting)
- **Status**: OPEN
- **Logged**: 2026-12-11 (S002)
- **Details**: Full list documented in `project_memory/REQUIREMENTS.md` Section 12 (`AMB-01` through `AMB-10`). Most urgent items requiring instructor/TA clarification or student decision:
  1. **`AMB-01`**: Pages 1, 3, 5 specify **two** control methods (RR and IK), whereas Page 6 states simulation errors apply to *"all **three** algorithm cases."*
  2. **`AMB-04`**: Page 1 says end-effector is optional (bare flange or pen gripper), whereas Page 5 states `pen_tip` frame *"is to be used in the project task"*, and Fig. 4a marks pen length `122.28 mm` as **`SHOULD MEASURE`**.
  3. **`AMB-03` & `AMB-02`**: Page 1 says teach `(1)` and compute `(2)` from `(end)` (and mentions legacy "pick-and-draw" / "second line"), whereas Page 3 mentions moving robot around to "start and target locations."
  4. **`AMB-05` & `AMB-06`**: `urInvKin.m` (Pages 3–4) vs. `ur5InvKin.m` (Page 5); `"ur5"` vs. `"ur5e"` lab robot; ROS vs. ROS 2 MATLAB bridge.
  5. **`AMB-07` & `AMB-09`**: No numeric thresholds given for $d_{SO(3)}$, $d_{\mathbb{R}^3}$, table $z_{\min}$, joint limits, or exact foam cube dimensions (`~13 cm` labeled).
  6. **`AMB-08` & `AMB-10`**: Exact demo time slot, team number/member initials/workload split, and whether the AI transcript PDF should be merged into `FinalProjectReport_TEAM#_MemberInitials.pdf` as an appendix.
- **Next Action**: Student to clarify `AMB-01`, `AMB-04`, `AMB-08`, and `AMB-10` with instructor/TAs and record approved decisions in `project_memory/DECISIONS.md`.

---

## ISS-007 — Local Git Author Identity & Phase 1 Checkpoint Approval

- **Severity**: Low
- **Status**: OPEN
- **Logged**: 2026-12-11 (S002)
- **Details**: Initial checkpoint `c98c178` captured Phase 0 infrastructure using neutral local committer metadata (`RDKDC Project Local <local@rdkdc.local>`) because no Git `user.name`/`user.email` was configured. Phase 1 files (`REQUIREMENTS.md`, `RESOURCE_INVENTORY.md`, updated `project_memory/*`, `archive/HANDOFF_2026-12-11_1343_CST.md`) remain uncommitted in the working tree awaiting student review and commit authorization per `AGENTS.md` Section 10.
- **Next Action**: Student to optionally set local `git config user.name` / `user.email` and authorize a Phase 1 checkpoint commit after reviewing Phase 1 deliverables.

---

## ISS-008 — GitHub Remote Visibility Unconfirmed & HTTPS Authentication Missing (`TASK-003` Stop-Gate)

- **Severity**: High (Blocker for GitHub remote connection & push)
- **Status**: OPEN (BLOCKED at Preflight Gate)
- **Logged**: 2026-12-11 (S003)
- **Details**:
  - Target URL: `https://github.com/DiDBro/RDKDC_JHU_2026fall_FInal.git`.
  - Unauthenticated `curl https://api.github.com/repos/DiDBro/RDKDC_JHU_2026fall_FInal` returned **HTTP/2 404 Not Found** (`VER-006`). While this proves the repo is **not public**, an unauthenticated `404` cannot distinguish a **private** repository from a **nonexistent** repository or URL typo (note capital `I` in `FInal`).
  - `GIT_TERMINAL_PROMPT=0 git ls-remote https://github.com/DiDBro/RDKDC_JHU_2026fall_FInal.git` failed with **`fatal: could not read Username for 'https://github.com': terminal prompts disabled`**, confirming GitHub HTTPS credentials are not configured on this host (`gh` CLI is also not installed).
  - Consequently, neither private visibility nor remote commit history could be confirmed, triggering the mandatory Section 1 stop-gate before adding `origin`, updating `AGENTS.md`, or pushing.
  - Additionally, local Git already exists on branch `master` (root commit `c98c178`) with uncommitted Phase 1 files; student should confirm whether to rename `master` → `main` and commit Phase 1 + updated `.gitignore`/`AGENTS.md` once authenticated.
- **Next Action**: Student to (1) verify on GitHub that `DiDBro/RDKDC_JHU_2026fall_FInal` exists with exact spelling and is set to **Private**, (2) configure secure local Git authentication (SSH key or HTTPS fine-grained PAT via `git-credential-cache` / `gh auth login`, never in chat), and (3) confirm branch rename (`master` → `main`) and whether to commit Phase 1 changes before pushing.

