# Member C Tasks — Differential Kinematics and Resolved-Rate Control

Allowed statuses: `TODO` | `IN_PROGRESS` | `STUDENT_IMPLEMENTED` | `TEST_PENDING` | `VERIFIED` | `BLOCKED`

| Task ID | Global Ref | Description | Status | Evidence | Next Action |
| --- | --- | --- | --- | --- | --- |
| `MC-001` | `ISS-004`, `REQ-CTL-02` | Locate prior Spatial/Body Jacobian & Resolved-Rate Control lab/HW implementations (keep historical lab directories Git-ignored) | `BLOCKED` | Not found under `/home/ubuntu/DDBRO/RDKDC/` (`VER-009`) | Retrieve from local backups / teammates |
| `MC-002` | `INTERFACES.md`, `ISS-009` | Agree with Members A, B, D on twist ordering (`[w; v]` vs. `[v; w]`), Jacobian frame (`J_s` vs. `J_b`), singularity threshold, and RR controller signature | `TODO` | `INTERFACES.md` draft created | Review & sign off in `INTERFACES.md` |
| `MC-003` | `TASK-011`, `REQ-CTL-02` | Independently implement/adapt Spatial or Body Jacobian verified numerically against Member B's aligned FK | `TODO` | Depends on `MC-001`, `MC-002`, Member B FK | Verify Jacobian numerically (e.g., finite-difference check) & record evidence |
| `MC-004` | `TASK-011`, `REQ-CTL-01`–`02` | Independently implement Resolved-Rate control module with singularity/velocity checks & submit PR from `feature/rr-control` to `main` | `TODO` | Depends on `MC-002`, `MC-003`, `AMB-01` | Submit PR using `.github/PULL_REQUEST_TEMPLATE.md` for Member A review |
