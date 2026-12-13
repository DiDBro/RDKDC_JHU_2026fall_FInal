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

## DEC-003 — Private GitHub Remote Integration & Persistent Git Workflow (`TASK-003`)

- **Date / Time**: 2026-12-11 13:48 CST (proposed S003); 2026-12-11 14:10 CST (verified & completed S005)
- **Session**: S003 / S005
- **Status**: Approved & Completed (`VER-007`)
- **Decision**:
  - Connected `/home/ubuntu/DDBRO/RDKDC/Final_project` to the verified **Private** GitHub repository `https://github.com/DiDBro/RDKDC_JHU_2026fall_FInal.git` (`origin`, primary branch `main`).
  - Renamed local `master` → `main` and merged the pre-existing remote initial commit (`e2d6ca5`, `README.md`) cleanly with `--allow-unrelated-histories` (`f132de3`), preserving both histories without force-pushing.
  - Expanded `.gitignore` to exclude restricted course materials, unauthorized instructor-provided source code, private AI transcripts (`ai_records/*` except `SESSION_INDEX.md`), credentials/tokens, personal/sensitive files, MATLAB caches/temp files, ROS 2 build/install/log artifacts, and unnecessary generated files.
  - Updated `AGENTS.md` (Sections 4, 10, 11) with the persistent Git startup/shutdown workflow; restricted all future pushes strictly to `origin/main` and permitted project files.
  - Pushed Phase 1 + workflow checkpoint **`3c42ee79c5081382d1803ffff2bba4be0cf5f192`** to `origin/main` using Git's local in-memory credential cache without exposing or storing secrets.
- **Rationale**: Synchronizes persistent multi-agent project memory safely across sessions and collaborators on a private repository while preserving strict course-material and credential boundaries.

---

## DEC-004 — Authorized Read-Only Inspection of `/home/ubuntu/DDBRO/RDKDC/` & Host Environment (`TASK-004`, `TASK-005`)

- **Date / Time**: 2026-12-11 14:15 CST (+0800)
- **Session**: S006
- **Status**: Approved & Completed (`VER-008`, `VER-009`)
- **Decision**:
  - Student authorized strictly read-only inspection of `/home/ubuntu/DDBRO/RDKDC/` (while keeping writable scope strictly limited to `/home/ubuntu/DDBRO/RDKDC/Final_project/`) and non-motion, read-only diagnostics of the Ubuntu/MATLAB/ROS 2/RViz environment.
  - Authorized creation of `environment/ENVIRONMENT_STATUS.md`, updated `project_memory/RESOURCE_INVENTORY.md`, `project_memory/GAP_ANALYSIS.md`, and `project_memory/PROJECT_PLAN.md`, with mandatory requirements strictly prioritized ahead of extra credit (`TASK-016`).
- **Rationale**: Establishes a verified baseline of available course code, software toolchains, and exact resource gaps before the student begins Phase 2/3 design and implementation.

---

## DEC-005 — Upgrade to Multi-Member Parallel Collaboration Architecture

- **Date / Time**: 2026-12-11 14:46–14:51 CST (+0800)
- **Session**: S008
- **Status**: Approved (Student-directed upgrade in S008; infrastructure checkpoint prepared locally for owner push approval)
- **Decision**:
  - Upgrade from single-owner sequential workflow to a 4-member parallel workflow (Member A: Project Lead & Integration; Member B: Kinematics & IK; Member C: Differential Kinematics & RR Control; Member D: Verification & Documentation).
  - Preserve all verified Phase 0/1 project memory, Git history (including owner's remote commit `9539412`), academic integrity rules, and robot safety rules.
  - Isolate per-member memory under `members/member_{a,b,c,d}/{STATE,TASKS,HANDOFF,WORKLOG}.md` and enforce global ownership (Member A maintains global `STATE.md`, `TASKS.md`, `HANDOFF.md`; non-Lead members propose global/interface updates via Pull Request using `.github/PULL_REQUEST_TEMPLATE.md`).
  - Add `project_memory/TEAM_ASSIGNMENTS.md`, unfilled human-approval template `project_memory/INTERFACES.md`, and `project_memory/CONTRIBUTION_MATRIX.md`.
  - Expand `.gitignore` to exclude historical laboratory directories (`Lab1/`–`Lab3/`, `Lab*_Work/`, `Lab*_Code/`, `Lab*_Written/`, `HW*/`, `metadata.yml`) in addition to restricted PDFs, unauthorized instructor code, secrets, and private AI transcripts.
  - Prepare four feature branches (`feature/integration`, `feature/kinematics`, `feature/rr-control`, `feature/verification`) from the approved collaboration baseline on `main` without overwriting existing branches, force-pushing, or auto-merging unreviewed changes.
- **Rationale**: Enables all four team members to develop and verify modules concurrently in isolated clones/worktrees without colliding on shared project memory or violating course privacy/integrity policies.






## DEC-006 — Owner-authorized completion of provisional collaboration bootstrap

- Time / session: 2026-12-11T14:53:38.927394+08:00, `OWNER-20261211T145338+0800-9b0cff9c`.
- Source: explicit user collaboration-upgrade request, authorization to commit/push permitted infrastructure, and confirmation that Antigravity stopped.
- Approved scope: English README, provisional four-member memory, governance/templates, resource protection, global handoff, and synchronization to the existing private repository.
- Clarification superseding S008 role assumptions in DEC-005: all human names, roles, lead designation, branch mappings and technical task allocations remain TBD until owner approval. No slot is automatically the lead. Historical records remain intact.
- One-time bootstrap exception: commit/publish reviewed infrastructure to `main` as explicitly requested, preserving S008 history; preserve existing feature branches and fast-forward only after inspecting their history. Future main changes require PR review; no general direct-push permission.
- No permission for access-control changes, invitations, detailed technical allocation, assignment code, algorithms or robot motion. Branch protection is not claimed.

---

## DEC-007 — Owner-Approved Team Allocation, Lab 3 Consolidation & Parallel Launch (`TASK-018`)

- **Date / Time**: 2026-12-12T10:32:00+08:00 (CST / Asia/Shanghai)
- **Session**: `OWNER-20261212T103200+0800-02811af0`
- **Status**: Approved by Repository Owner & Designated Project Lead (**Di Xiao**); member assignments are **owner-approved proposed assignments pending acknowledgement by individual team members**.
- **Decision**:
  - Designated **Di Xiao (Member A)** as Project Lead and System Integration (`feature/integration`).
  - Assigned proposed parallel roles and branches (pending individual member acknowledgement):
    - **Member A — Di Xiao (DX)**: Project Lead & System Integration (`feature/integration`; primary owner of `TASK-007`, `TASK-009`, `TASK-010`, `TASK-014`, `TASK-018`).
    - **Member B — Chuhan Zhang (CZ)**: Kinematics & Inverse Kinematics (`feature/kinematics`; primary owner of `TASK-008`, `TASK-012`).
    - **Member C — Zixuan Chen (ZC)**: Differential Kinematics & Resolved-Rate Control (`feature/rr-control`; primary owner of `TASK-011`).
    - **Member D — Ruihan Zhang (RZ)**: Simulation, Verification & Documentation (`feature/verification`; primary owner of `TASK-006`, `TASK-013`, `TASK-015`).
    - Optional extra credit (`TASK-016`) remains unassigned and strictly deferred post-mandatory.
  - Authorized consolidation of verified `Lab3/rdkdclab3/` audit findings (`OWNER-20261212T095305+0800-2b791994`) into global project memory while keeping `Lab1/` and `Lab3/` strictly Git-ignored.
  - Authorized creation of independent member work packages (`members/member_<x>/WORK_PACKAGE.md`), tool-agnostic agent prompts (`prompts/`), updated `INTERFACES.md` (remaining **DRAFT / UNAPPROVED** with Human Approval Checklist), single-entry-point `README.md`, Dec. 12–16 parallel schedule (`PROJECT_PLAN.md`), and safe non-destructive synchronization of `main` and all 4 feature branches to `origin` (preserving local commits cleanly if HTTPS auth has expired).
  - Official `TEAM#`, demo slot, and all assignment-specific technical decisions remain uninvented (`TBD`) pending TA/human confirmation.
- **Rationale**: Transitions the team cleanly from provisional infrastructure into structured, parallel, integrity-compliant student execution across Dec. 12–16, 2026.

## DEC-008 — Phase 2 Owner Input and Candidate Convention Review

- Session: `MA-20261212T110459+0800-ebecba78` (2026-12-12T11:04:59+08:00; Asia/Shanghai).
- Source: explicit interactive responses from Di Xiao (Member A / Project Lead).
- Model: owner answered **UR5e**, then identified **TA confirmation** as the source. Recorded as owner-reported TA confirmation; no TA correspondence inspected and separate simulation/hardware applicability not explicitly stated. End-effector choice remains unanswered.
- Owner approved submitting **[v; omega] and m/rad/s** as candidates for B/C/D review. This is approval to propose, **not adoption or team sign-off**.
- INTERFACES remains DRAFT; all existing agreement values/check boxes and human sign-offs remain pending. No safety threshold, tool offset, function signature or Jacobian representation was approved.
- Next: A confirms model scope/tool selection and obtains affected-human reviews; preserve ISS-004/006/009/010 as unresolved where evidence is missing.

## DEC-009 — Owner authorizes future AI algorithm generation/modification

- Date: 2026-12-13 (Asia/Shanghai); session: `MA-20261213T034519+0800-8c1512f6`; human authority: Di Xiao, Member A / Project Lead.
- User requested future records allow AI generation and modification of algorithms. This prospectively supersedes the former repository prohibition for algorithms and design pseudocode.
- Scope clarification asked: whether corresponding MATLAB assignment source generation/modification is also allowed. No answer recorded yet; source-code authorization remains pending and the existing code restriction remains effective.
- Record real provenance, human review, actual verification and full private interactions. Do not rewrite historical prompts, logs or authorship. Substantive report answers outside this scope remain student work.
- This records owner authorization only; instructor permission has not been independently confirmed. Privacy/resource exclusions, human interface approval, branch ownership/PR review and robot safety restrictions remain unchanged.
- Context: owner confirmed Member C's local handoff includes AI-generated/modified algorithms/source. That factual attribution is retained. Package source was not modified, committed or merged. Independent offline rerun passed; integration readiness and submission eligibility are separate questions.

### DEC-009 source-code scope confirmation — 2026-12-13 (Asia/Shanghai)

- Di Xiao explicitly confirmed that permitted AI assistance includes algorithms and their corresponding MATLAB source code. This resolves and supersedes the pending scope question recorded above; the earlier entry is retained as history.
- Future algorithm/source generation, modification and debugging are permitted within assigned task/file scope. Record AI provenance, human review and actual verification; no retroactive claim of independent student authorship.
- Course authorization remains a separate unverified fact. This does not approve C's package, shared interfaces, hardware operation or source distribution. Existing privacy, safety, branch and review requirements remain effective.

## DEC-010 — Repository visibility intentionally PUBLIC — 2026-12-13T04:10+08:00 (owner decision, Di Xiao)

- Owner intentionally changed visibility Private → Public to simplify onboarding/resource access; not a security incident.
- Policy: public visibility alone does not block authorized sync. Only explicitly approved, non-sensitive management/collaboration files are published. Restricted course materials, assignment solutions, unauthorized source, personal info, credentials and private AI transcripts stay local/Git-ignored. Content review before every push remains mandatory. Visibility does not override instructor copyright/distribution/academic-integrity rules. Supersedes earlier "private" wording in AGENTS.md Sec. 10, README and COLLABORATION_PROTOCOL.

---

## DEC-011 — Confirmed Owner Control Decisions (UR5, Pen Gripper, RR & IK, Position Mode, 20% Speed Scaling)

- **Date / Time**: 2026-12-13T06:42+08:00 (Asia/Shanghai)
- **Session**: `MA-20261213T064157+0800-8f3c2d91`
- **Authority**: Explicit owner confirmation by **Di Xiao (Member A, Project Lead)**
- **Status**: Approved owner project decisions (engineering scope; **NOT** physical hardware safety authorization and **NOT** full team `INTERFACES.md` sign-off)
- **Decisions**:
  1. **Robot Model**: **UR5** (NOT UR5e) for both RViz simulation and physical demonstration. *(Supersedes `DEC-008`'s earlier owner-reported UR5e assumption and resolves `AMB-06` model selection; historical UR5e audit logs `VER-014`–`VER-019` are preserved intact and reassessed against UR5 in `VER-020` / `UR5_PARAMETER_QUALIFICATION.md`.)*
  2. **End-Effector**: **Pen Gripper** (`pen_tip` controlled frame; resolves `AMB-04` tool choice; physical measurement of $g_{\text{tool0},\text{pen\_tip}}$ remains mandatory per PDF Fig. 4a `SHOULD MEASURE`).
  3. **Required Control Methods**: **Resolved-Rate (RR)** and **Inverse Kinematics (IK)**. *(Page 6 reference to a third algorithm case, `AMB-01`, remains pending instructor/TA clarification.)*
  4. **Joint Command Mode**: **Position Mode** for both RR and IK (`ur5_interface.move_joints` → `rdkdc/joint_pos_msg` → `joint_trajectory_controller/joint_trajectory`). *(Resolves open mode choice D4; Position-Mode stop/cancel/timeout/completion behavior remains **UNVERIFIED**.)*
  5. **Requested Speed Scaling**: **20% (`0.20`)**. *(Must NOT overwrite stricter course `ur5_interface.speed_limit = 0.25 rad/s`, controller, or lab safety limits; distinguish percentage speed scaling from absolute joint/Cartesian velocity caps; speed scaling alone does not guarantee safe motion; see `ISS-013` regarding unscaled `joint_trajectory_controller`.)*
  6. **Remaining Numerical Parameters**: Qualified from peer-reviewed literature, official Universal Robots UR5 / ROS 2 Jazzy documentation, verified local laboratory evidence, and simulation results (`project_memory/UR5_PARAMETER_QUALIFICATION.md`). Published values and simulation candidates are strictly separated from measured parameters and approved hardware safety limits.
- **Boundaries**: Does NOT authorize physical robot operation, controller-config modifications, or bypassing Hardware Safety Gate H1 (`AGENTS.md` Sec. 8). All affected teammates (Members B, C, D) are notified via the established coordination process (`TEAM_STATUS.md`, `TASKS.md`, `INTERFACES.md`, `UR5_PARAMETER_QUALIFICATION.md`) without overwriting teammate implementations or branches.

---

## DEC-012 — Owner Lifts All Repository AI Usage Prohibitions & Opens Full AI Assistance Permissions

- **Date / Time**: 2026-12-13T23:00+08:00 (Asia/Shanghai)
- **Session**: `MA-20261213T224411+0800-7a3e91c4`
- **Authority**: Explicit owner directive by **Di Xiao (Member A, Repository Owner & Project Lead)**
- **Status**: Approved repository policy (prospectively supersedes `DEC-001` and `DEC-009` AI-usage restrictions; historical entries remain preserved)
- **Decision**:
  - Removed all repository-level AI usage prohibitions and opened **full AI assistance permissions** across `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `README.md`, `.github/ISSUE_TEMPLATE/bug.md`, `.github/PULL_REQUEST_TEMPLATE.md`, `prompts/{MEMBER_A_AGENT,MEMBER_B_AGENT,MEMBER_C_AGENT,MEMBER_D_AGENT,INTEGRATION_REVIEW,RESUME_SESSION}.md`, `project_memory/COLLABORATION_PROTOCOL.md`, and `members/member_a/WORK_PACKAGE.md`.
  - Removed the `REQ-AI-02` restriction row from `project_memory/REQUIREMENTS.md` per explicit owner instruction (also aligning with remote `origin/feature/integration` `e19e3b2`).
  - AI agents are now fully permitted by the repository owner to assist with code generation/modification/debugging, algorithm design, unit/integration tests, mathematical derivations, analysis, and technical report/documentation drafting.
- **Preserved Non-Negotiable Boundaries**:
  - Truthfulness: never fabricate experimental results, verification evidence, or approvals, and do not rewrite historical records.
  - Robot physical safety (`AGENTS.md` Sec. 8): no autonomous physical robot motion commands, hardware launches, or safety-setting modifications.
  - Security & resource hygiene: never commit secrets/tokens (e.g. `Username DiDBro token.txt`) or restricted course materials to public Git. Note truthfully that repository-owner workflow policy does not alter external course grading policies.
