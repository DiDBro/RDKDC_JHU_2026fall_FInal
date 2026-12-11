# Requirements and Task Tracking

Allowed statuses (per `AGENTS.md` Section 6):
`TODO` | `IN_PROGRESS` | `STUDENT_IMPLEMENTED` | `TEST_PENDING` | `VERIFIED` | `BLOCKED`

> A task cannot be marked `VERIFIED` without actual supporting evidence logged in `project_memory/VERIFICATION.md`.

---

## Task Register

| Task ID | Title | Requirement Ref | Status | Evidence | Next Action |
| --- | --- | --- | --- | --- | --- |
| `TASK-001` | Initialize persistent multi-agent collaboration infrastructure | S001 Immediate Initialization Task; `AGENTS.md` Sec. 3–6, 9, 11 | `VERIFIED` | `VER-001`, `VER-002` (verified directory tree, untouched PDF, no `.git` created) | Complete; proceed to `TASK-002` |
| `TASK-002` | Review `FinalProject_RDKDC_2026F.pdf` and extract official requirements & deliverables | `FinalProject_RDKDC_2026F.pdf`; `AGENTS.md` Sec. 1, 5, 7 | `TODO` | None (`FinalProject_RDKDC_2026F.pdf` confirmed present, not yet read) | Read PDF locally in S002 (no external upload) and decompose into requirement-linked tasks and reference notes |
| `TASK-003` | Decide on Git version control & `.gitignore` policy | `AGENTS.md` Sec. 10; `ISS-002` | `BLOCKED` | `git rev-parse` confirmed no Git repo exists (`VER-001`) | Await student approval on whether to run `git init`, define `.gitignore` (excluding restricted PDF/private records if needed), and create an initial checkpoint commit |
| `TASK-004` | Perform read-only inspection of MATLAB, ROS 2, RViz, and UR5(e) environment | `AGENTS.md` Sec. 1, 8; `ISS-003` | `TODO` | None | After `TASK-002`, run read-only checks for MATLAB, ROS 2 distro, workspace packages, and RViz setup; document findings in `environment/` |
| `TASK-005` | Inventory any existing student work and confirm UR5 vs. UR5e lab logistics | `AGENTS.md` Sec. 4, 7, 8; `ISS-004` | `TODO` | Only `FinalProject_RDKDC_2026F.pdf` observed in project root (`VER-001`) | Confirm with student whether starter/student code lives elsewhere and clarify hardware/simulation expectations |
| `TASK-006` | Complete S001 AI transcript archival verification | `AGENTS.md` Sec. 9; `ISS-005` | `IN_PROGRESS` | `ai_records/SESSION_INDEX.md` and `ai_records/S001_2026-12-11.md` created | Student to verify or export full S001 chat transcript into `ai_records/` and confirm completion |

---

## Assignment Deliverables (To Be Populated After `TASK-002`)

*Not yet populated. Do not assume deliverables, mathematical derivations, kinematic conventions, control laws, test cases, or report sections until `FinalProject_RDKDC_2026F.pdf` is reviewed.*
