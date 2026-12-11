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
