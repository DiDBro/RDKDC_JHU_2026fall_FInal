# Member A — Phase 2 Handoff

Prepared: 2026-12-12T11:04:59+08:00 · Session: `MA-20261212T110459+0800-ebecba78` · Agent: OpenAI Codex (exact model not exposed).
Owner: **Di Xiao (Member A)** · Branch: `feature/integration`.
Read this handoff, [STATE.md](STATE.md), [TASKS.md](TASKS.md), [WORK_PACKAGE.md](WORK_PACKAGE.md), and [shared interfaces](../../project_memory/INTERFACES.md); reuse existing audits.

## 1. Next actionable Member A work

1. `MA-WP-001`: request official IK and FK-vs-IK test through authorized course channels using the questions below; record source/version when received and keep files Git-ignored.
2. `MA-WP-002`: collect B/C/D role acknowledgements and their review of the proposed conventions; resolve tool/model scope, frames, canonical paths and module contracts before adoption.
3. `MA-WP-003`: student independently drafts main-program organization against approved requirements. Prepared integration acceptance checklist below supports this work; no architecture, algorithm, pseudocode or assignment source has been supplied by the agent.
4. Coordinate lab access, measurements, team number and demo slot now; do not wait for B/C implementation to arrange these.

## 2. Ready-to-share team onboarding brief (prepared, not sent)

All members: use your own clone or isolated worktree, one active agent writer, and acknowledge your assigned role. Read AGENTS, your work package/prompt and own handoff. Reuse VER-008 through VER-013; local restricted Lab 3 files are obtained through authorized course channels, not GitHub.

**Remote baseline caveat:** at session start all five remote refs were 64bc8ff. Only feature/integration was updated here to contain approved 4551c9a. Before B/C/D rely on the new prompts/work packages in their assigned branch, coordinate reviewed integration into main and incorporation into their branches by their respective owners. Do not reset or force-update their branches. They can review the package on feature/integration meanwhile.

| Member / branch | Work package / agent prompt | Start now / expected first deliverable | Dependencies for later work |
| --- | --- | --- | --- |
| B — Chuhan Zhang / `feature/kinematics` | `members/member_b/WORK_PACKAGE.md`; `prompts/MEMBER_B_AGENT.md` | `MB-WP-001`: reuse FK/type/frame findings and submit human-authored contract questions; `MB-WP-002`: student independently develops design notes/test requirements. Deliver acknowledgement, convention proposal and official-resource status. | Official IK + FK-vs-IK test, approved model/tool/frame contract; formal verification and implementation remain gated. |
| C — Zixuan Chen / `feature/rr-control` | `members/member_c/WORK_PACKAGE.md`; `prompts/MEMBER_C_AGENT.md` | `MC-WP-001`: reconcile existing twist/unit/type findings in own notes; `MC-WP-002`: student performs offline numerical checks with explicitly recorded local conventions. Deliver observations bound to source revision, proposed Jacobian/RR contract and limitations. | Own authorized local files; final acceptance needs approved FK/frame/model/unit contracts. Official IK is not required for independent offline Jacobian checks. Do not run historical motion scripts. |
| D — Ruihan Zhang / `feature/verification` | `members/member_d/WORK_PACKAGE.md`; `prompts/MEMBER_D_AGENT.md` | `MD-WP-001/002/003`: student prepares report headings with empty results, proposes evidence/logging fields and test plan, coordinates private transcript exports. Deliver outline, schema proposal and archive gap list. | Execution needs integrated approved modules; final results require actual runs; report packaging needs TA instructions, team number and all exports. |

**PR requirements (all members):** source your assigned branch, target main, use `.github/PULL_REQUEST_TEMPLATE.md`; state task ID, authored/assisted provenance, exact tested revision, actual evidence and limitations, dependencies and proposed interface changes. Update only your own memory, use `[Member X][Task ID] Description`, review tracked/staged content, and exclude course files/private exports. Lead and affected humans review; no direct development push to main, force-push, silent conflict resolution or claimed approval without evidence. Student MATLAB files require the existing narrow provenance/distribution approval before tracking; never bypass the blanket .m exclusion with add -f.

## 3. TA / owner clarification queue (draft for Di Xiao to send)

- Where are the official `urInvKin.m` / `ur5InvKin.m`, FK-vs-IK Test Function, official Lab 3 handout and Keating reference? Which version/model and acceptance criteria apply?
- Owner reports TA-confirmed **UR5e**. Record whether this covers both simulation and the assigned physical demo robot; do not infer geometry/frame verification from the model name.
- Is bare tool0 permitted, or is pen_tip required? Which tool is assigned, and what physical measurements must be documented?
- Are two control methods required, or a third case? Clarify the legacy wording/teaching requirements (`AMB-01/02/03`).
- Confirm numerical acceptance/safety criteria or who approves them, physical measurements, lab access, official team number, demonstration slot and transcript PDF packaging (`AMB-07/08/09/10`).

No message has been sent on the user's behalf. No issue is closed by this prepared list.

## 4. Interface approval workflow

See `INTERFACES.md` Section 6 and `DEC-008`.
1. Owner input: UR5e reported as TA-confirmed; [v; omega] and m/rad/s approved **as candidates only**. End-effector answer, model scope and remaining contract fields pending.
2. B/C propose frames, transformation direction, Jacobian convention, joint order/shape, exact module signatures and canonical helper paths in their own notes/PRs. D proposes logging and acceptance evidence. A coordinates robot interface/safety assumptions.
3. Affected humans review each proposed row with source, scope, date and PR reference. A statement about a candidate is not a sign-off.
4. Only after explicit approvals populate agreement values/check boxes; the complete agreement remains DRAFT until its required sign-offs exist.

## 5. Integration acceptance checklist (preparation only)

- **Main organization / dependencies:** student records intended module responsibilities, input/output requirements and unresolved dependency owners; actual workflow design and implementation remain student work.
- **Robot interface:** confirm robot/model scope, endpoint/frame names, joint order, units and approved tool offset; distinguish installed interface observations from approved configuration.
- **Path consistency:** proposed canonical helper set needs B/C agreement. Student supplies resolved MATLAB file paths (for example, `which -all` evidence), versions and intended dependencies. No recursive addition of mixed historical lab folders; no helper selected or path changed here.
- **Numerical evidence:** B owns official FK-vs-IK results; C owns independent Jacobian/RR evidence; source revision, local convention, test inputs, actual outputs and acceptance source must accompany results.
- **Safety coordination:** human-approved limits, measured workspace/tool quantities, stop responsibilities and motion-free rejection evidence are required. Existing interface defaults are not approved safety thresholds.
- **Integration readiness:** reviewed B/C modules and agreed interfaces precede integrated acceptance; D records actual simulation evidence with commit and environment. Missing IK does not block standalone document preparation or C's offline checks.
- **Demonstration readiness:** confirmed lab slot/operator/supervisor, measurements and existing H1 requirements; RViz alone is not physical safety evidence. No robot/controller operation by agents.

## 6. Evidence, Git, archive and resumption

- Clean starting tree at `4551c9acea757148a748bda7f62ea4e564ef8c82`; safely switched main → feature/integration. One listed worktree; prior user confirmed outgoing agent stopped.
- Successful fetch/live refs: all five remotes initially at `64bc8ff77980183bc0319ead93c655c35458437e`; assigned branch comparison `0 1` (remote-only/local-only). No divergent changes.
- Approved origin identity and private visibility verified. 63 tracked files were Markdown/.gitignore; credential-pattern scan found no matches. Baseline diff whitespace check passed.
- Fast-forward push of approved `4551c9a` to origin/feature/integration succeeded and remote SHA matched. Other branch refs were preserved. Final session checkpoint is the commit containing this handoff; consult `git log -1` and the ignored session receipt for final hash/sync result.
- Only management records changed; no course source edited, no MATLAB tests claimed, no controller or motion commands executed.
- Open: ISS-004 partial recovery; ISS-006 ambiguities; ISS-009 integration hazards; ISS-010 acknowledgements/sign-off; ISS-005 complete private exports; reviewed distribution of 4551c9a to other branches.
- Archive: available chat/tool export under `ai_records/MA-20261212T110459+0800-ebecba78/`, **PARTIAL**. Di Xiao must export/save the complete chat including final output and verify credential redaction. Metadata is public-to-team; transcript is Git-ignored.
- Next agent: use Member A mode on feature/integration, inspect only changed status/refs and new human answers; do not repeat inventories, independently approve conventions or write assignment code.
