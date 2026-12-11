## Pull Request Summary

- **Author / Role**: <!-- e.g., Member B (Kinematics and IK) -->
- **Source Branch**: <!-- e.g., feature/kinematics -->
- **Target Branch**: <!-- e.g., main (requires Member A review) -->
- **Linked Task(s) / Requirement(s)**: <!-- e.g., TASK-008, REQ-FRM-01 -->

### What Changed
- <!-- Concise bullet summary of student-authored changes or project-memory proposals -->

### Proposed Global Memory / Interface Updates (If Any)
- [ ] No direct edits to shared global `project_memory/STATE.md`, `TASKS.md`, or `HANDOFF.md` (required for Members B, C, D)
- [ ] Proposes changes to `project_memory/INTERFACES.md` (requires human team sign-off before merging)
- [ ] Member-specific files under `members/member_<x>/` are updated

---

## Mandatory Compliance Checklist

### Academic Integrity (`AGENTS.md` Sec. 2)
- [ ] All mathematical derivations, algorithms, MATLAB/ROS 2 code, and report text in this PR were **independently authored by human team members** (zero agent-generated assignment code/solutions).
- [ ] All AI interactions used during this work are archived locally under `ai_records/` (for `REQ-AI-02` PDF report submission).

### Privacy & Repository Hygiene (`AGENTS.md` Sec. 10)
- [ ] Inspected `git diff` and the exact staged file list (did NOT use blind `git add .`).
- [ ] Contains **NO** restricted course PDFs (`FinalProject_RDKDC_2026F.pdf`, `*.pdf`), historical lab directories (`Lab1/`–`Lab3/`, `metadata.yml`), unauthorized instructor-provided source code, private AI transcripts, credentials/tokens, or generated build/temp files.

### Robot Safety & Verification (`AGENTS.md` Sec. 8)
- [ ] No physical robot motion was executed by an AI agent; controller/safety configs were not modified without human lab authorization.
- [ ] Actual observed verification evidence (unit tests, FK-vs-IK test output, RViz $d_{SO(3)}$ / $d_{\mathbb{R}^3}$ results, etc.) is recorded in `project_memory/VERIFICATION.md` or attached below (acknowledging RViz alone is NOT proof of physical collision safety).

### Interface & Integration Compatibility
- [ ] Verified consistency with `project_memory/INTERFACES.md` (units, frame definitions, twist ordering, function signatures).
- [ ] Ready for **Member A (Project Lead)** review and merge approval.
