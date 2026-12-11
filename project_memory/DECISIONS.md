# Student-Approved Technical and Project Decisions

> Only record decisions explicitly approved by the student, with date, session ID, and rationale.
> Source provenance must be clearly distinguished (`Student-approved`, `Instructor-provided`, etc.).

---

## DEC-001 — Adoption of Universal Agent Protocol and Multi-Agent Repository Structure

- **Date / Time**: 2026-12-11 13:31 CST (+0800)
- **Session**: S001
- **Status**: Approved (Student-authored instruction in S001)
- **Decision**:
  - Establish `AGENTS.md` as the single authoritative operating protocol for all AI agents working in `/home/ubuntu/DDBRO/RDKDC/Final_project`.
  - Add provider-specific entry points `CLAUDE.md` and `GEMINI.md` that defer to `AGENTS.md`.
  - Maintain persistent project memory under `project_memory/`, verbatim AI interaction logs under `ai_records/`, archived handoffs under `archive/`, and organizational directories `environment/`, `references/`, `results/`, and `report/`.
  - Enforce strict academic integrity (no agent-generated assignment code/solutions), robot safety (read-only default; student-only hardware execution), and no unauthorized Git repo creation/commits or modification of existing files.
- **Rationale**: Enables sequential collaboration across independent AI agents without shared chat history while complying with JHU EN.530.646 academic integrity and AI archival requirements.

---

## DEC-002 — Local Git Initialization, `.gitignore` Policy, and Initial Checkpoint (`TASK-003`)

- **Date / Time**: 2026-12-11 13:40 CST (+0800)
- **Session**: S002
- **Status**: Approved (Student-authorized in Phase 1 prompt after passing cross-agent continuity test)
- **Decision**:
  - Initialize a **local-only** Git repository in `/home/ubuntu/DDBRO/RDKDC/Final_project` (no remote created, no push).
  - Add `.gitignore` excluding credentials/secrets, restricted course materials (`FinalProject_RDKDC_2026F.pdf`, `*.pdf`, `*.pptx`, `*.docx`), private AI interaction transcripts (`ai_records/*` while keeping `!ai_records/SESSION_INDEX.md`), temporary/backup files, MATLAB/ROS 2/LaTeX generated artifacts, and large video recordings.
  - Create initial checkpoint commit **`c98c178`** on branch `master` containing only the permitted Phase 0 project-management infrastructure (13 files).
  - Note: Because no global Git user identity was configured in the sandbox environment, the initial commit used neutral local committer metadata (`RDKDC Project Local <local@rdkdc.local>`) via `-c` flags without altering global Git config; student may configure preferred local `user.name` and `user.email` at any time.
- **Rationale**: Provides safe local version-control checkpoints while strictly preventing accidental commits of restricted JHU course materials, credentials, or private AI transcripts.

---

## DEC-003 — Conditional Authorization for GitHub Remote Integration (`TASK-003`)

- **Date / Time**: 2026-12-11 13:48 CST (+0800)
- **Session**: S003
- **Status**: Conditionally Approved (Gated on Private Visibility Verification & Authentication — `ISS-008`)
- **Decision**:
  - Student authorized connecting `/home/ubuntu/DDBRO/RDKDC/Final_project` to `https://github.com/DiDBro/RDKDC_JHU_2026fall_FInal.git`, tightening `.gitignore`, establishing a persistent Git startup/shutdown workflow in `AGENTS.md`, and pushing to `origin/main` **strictly subject to**:
    1. Confirming the remote repository is **private** (mandatory stop-gate if unconfirmed).
    2. Inspecting remote history prior to pushing (no force-push or history overwrite).
    3. Authenticating securely outside the conversation (never sharing credentials in chat).
    4. Never committing restricted course PDFs, unauthorized instructor code, complete private AI transcripts, credentials, or temp/build files.
- **Current Gate Status**: **STOPPED at Preflight (`VER-006`)** because GitHub authentication is not yet configured and unauthenticated `404` cannot conclusively confirm private visibility vs. nonexistent URL. Remote connection, `AGENTS.md` update, and push will proceed only after `ISS-008` is cleared.


