# RDKDC_JHU_2026fall_FInal
Chuhan Zhang Di Xiao Zixuan Chen RUihan Zhang
# Project Upgrade — Multi-Member Parallel Collaboration

Resume the existing RDKDC Final Project from the latest verified Git checkpoint.

We are upgrading from a single-owner sequential multi-agent workflow to a multi-member parallel development workflow.

Preserve all existing verified project memory, Git history, academic integrity restrictions, and robot safety rules.

## Team Structure

- Member A: Project Lead and Integration
- Member B: Kinematics and IK
- Member C: Differential Kinematics and Resolved-Rate Control
- Member D: Verification and Documentation

## Required Infrastructure

1. Create or update README.md using the team collaboration README supplied by the project owner.
2. Update AGENTS.md to support parallel work by independent human team members and sequential agent handoffs within each member's workspace.
3. Create member-specific project memory directories:
   - members/member_a/
   - members/member_b/
   - members/member_c/
   - members/member_d/
4. Initialize STATE.md, TASKS.md, HANDOFF.md, and WORKLOG.md for each member.
5. Create project_memory/TEAM_ASSIGNMENTS.md.
6. Create project_memory/INTERFACES.md as an unfilled technical agreement template requiring human approval.
7. Create project_memory/CONTRIBUTION_MATRIX.md.
8. Create a pull request template under .github/.
9. Update .gitignore to prevent accidental distribution of historical laboratory resources, restricted course materials, secrets, and private AI transcripts.

## Ownership Rules

Member A maintains global project state and coordinates integration.

Other members maintain their own member-specific records.

Agents must not simultaneously overwrite shared STATE.md, TASKS.md, or HANDOFF.md.

Proposed global changes must be submitted for the project lead's review.

## Git Workflow

Prepare the following feature branches from the approved collaboration baseline:

- feature/integration
- feature/kinematics
- feature/rr-control
- feature/verification

Do not overwrite existing branches.

Do not force-push.

Do not automatically merge unreviewed changes into main.

Each member must use their own clone or isolated Git worktree.

Only authorized project files may be synchronized remotely.

## Restrictions

Do not generate assignment code, direct assignment answers, or assignment-specific solution algorithms.

Do not modify existing laboratory implementations.

Do not launch robot controllers or execute physical motion.

Do not expose restricted materials or authentication credentials.

Preserve the instructor's academic integrity requirements.

## Final Deliverables

Report the updated directory structure, branch assignments, member ownership rules, and any migration issues.

Archive the session and prepare a clean infrastructure checkpoint for the project owner's approval.
