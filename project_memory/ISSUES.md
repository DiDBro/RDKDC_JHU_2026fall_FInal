# Unresolved Issues, Ambiguities, and Blockers

> Record unresolved problems, missing information, and ambiguities here.
> Never assume missing frame definitions, robot dimensions, joint ordering, tool offsets, safety thresholds, or course rules.

---

## ISS-001 — Project Specification PDF Not Yet Parsed

- **Severity**: High (Blocker for technical planning)
- **Status**: OPEN
- **Logged**: 2026-12-11 (S001)
- **Details**: `FinalProject_RDKDC_2026F.pdf` (24,080,197 bytes, instructor-provided resource) is present in the project root, but its contents were intentionally not read during Session S001 (initialization-only scope).
- **Unknowns**: Exact assignment requirements, deliverable checklist, grading rubric, UR5 vs. UR5e model specification, coordinate frame definitions, kinematic parameters, tool offsets, safety thresholds, starter code links/instructions, report questions, and instructor AI-archival submission format.
- **Next Action**: Read `FinalProject_RDKDC_2026F.pdf` locally (without uploading to external services) in Session S002 and populate concrete requirement-linked tasks in `project_memory/TASKS.md`.

---

## ISS-002 — No Git Repository Initialized

- **Severity**: Medium
- **Status**: OPEN (Awaiting student decision)
- **Logged**: 2026-12-11 (S001)
- **Details**: Read-only check (`git rev-parse --show-toplevel --is-inside-work-tree`) confirmed that `/home/ubuntu/DDBRO/RDKDC/Final_project` is not inside a Git repository (up to mount point `/home/ubuntu/DDBRO/RDKDC`).
- **Constraints**: Per `AGENTS.md` Section 10 and S001 instructions, agents must NOT initialize a Git repository, create a nested repository, commit changes, or push to any remote without explicit student approval. Also, restricted course materials (`FinalProject_RDKDC_2026F.pdf`), credentials, and private transcripts must never be committed to a public repository.
- **Next Action**: Student to decide whether to initialize a local Git repository (with an appropriate `.gitignore`) and authorize an initial checkpoint commit.

---

## ISS-003 — MATLAB, ROS 2, RViz, and UR5(e) Environment Uninspected

- **Severity**: Medium
- **Status**: OPEN
- **Logged**: 2026-12-11 (S001)
- **Details**: No development tools, MATLAB versions/toolboxes, ROS 2 distributions/workspaces, RViz configurations, UR5(e) packages, or starter files outside `/home/ubuntu/DDBRO/RDKDC/Final_project` have been inspected yet.
- **Next Action**: After reviewing the project PDF, perform a read-only environment inspection and document verified tool versions and workspace paths under `environment/`.

---

## ISS-004 — Existing Student Work and Hardware/Lab Logistics Unknown

- **Severity**: Medium
- **Status**: OPEN
- **Logged**: 2026-12-11 (S001)
- **Details**: Only `FinalProject_RDKDC_2026F.pdf` was found in `/home/ubuntu/DDBRO/RDKDC/Final_project`. It is not yet known whether the student has existing MATLAB/ROS 2 code in another directory, whether lab hardware is UR5 or UR5e, or what lab access/schedule constraints apply prior to the December 16, 2026 deadline.
- **Next Action**: Ask the student to confirm any existing code locations, robot hardware variant (UR5 vs. UR5e), and lab schedule.

---

## ISS-005 — Platform-Level Transcript Export Confirmation Pending for S001

- **Severity**: Low
- **Status**: OPEN
- **Logged**: 2026-12-11 (S001)
- **Details**: Session S001's verbatim user prompt, tool calls/outputs, modified files, and final response are recorded in `ai_records/S001_2026-12-11.md`. However, because the final agent message is emitted at the end of the turn and platform UI export may be preferred for independent auditability, full archival completeness requires student verification or export of the platform conversation transcript if required by the instructor.
- **Next Action**: Student to verify `ai_records/S001_2026-12-11.md` against the displayed chat response (or save an exported copy from the client UI under `ai_records/`) and update archival status in `ai_records/SESSION_INDEX.md`.
