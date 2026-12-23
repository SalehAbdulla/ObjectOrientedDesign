# Test Evidence — SCAIS

**Run date:** 23 December 2026
**Machine:** Windows 11, Visual Studio 18 Community, .NET Framework 4.8, SQL Server LocalDB (`MSSQLLocalDB`)
**Build under test:** Debug | Any CPU, `MSBuild SCAIS.sln` — 0 errors
**Data:** schema and seed re-applied before the run (`Database\SCAIS.mdf` deleted; the application rebuilt it on start-up)
**Method:** the running application was driven through its real user interface — every field was typed, every button pressed, every dialog answered — and each state was captured as a screenshot. Nothing was stubbed.
**Screenshots:** `docs/video/screenshots/` (the numbers below are the file names there)

---

## 1. The nine-step demonstration path

| # | Step | Expected | Observed | Result | Screenshot |
|---|---|---|---|---|---|
| 1 | Sign in with a wrong password: `student02` / `wrong` | Refused with one message that does not say which half was wrong | Status line: *"The username or password is not correct."* | **PASS** | `02-login-wrong.png` |
| 2 | Sign in as `student02` / `Student@123` | Welcome message shows the student's profile and the dashboard it will open; the student dashboard opens; no unread messages | *"Welcome, Sara Ahmed Jassim. Student - Networking - GPA 3.15. Opening the Student Dashboard."* → Student Dashboard, "No unread messages" | **PASS** | `03-welcome-student.png`, `04-student-dashboard.png` |
| 3 | Open **My academic record and course plans** → **My record** | Courses in the three states; a credits summary | *"Sara Ahmed Jassim: 3 completed, 1 in progress, 1 pending, 9 credit hours earned."* Rows: IT101 C+, IT102 A-, IT103 A (Completed); IT104 (InProgress); IT105 (Pending) | **PASS** | `05-my-record.png` |
| 4 | **Eligible courses and new plan** tab | Every track and core course with a verdict and a reason; IT221 blocked, naming IT220; IT220 blocked, naming IT107 | 15 rows. IT101–IT104 *Blocked — Already taken* (completed / in progress); IT105–IT108, IT150, IT151 *Eligible*; IT220 *Blocked: Prerequisite - must first complete IT107*; IT221 *Blocked: Prerequisite - must first complete IT220*; IT222–IT224 blocked on IT220 | **PASS** | `06-eligible-list.png`, `08-eligible-it221-blocked.png` |
| 5 | Select IT107 Computer Networks → **Add selected to plan** | The course is added to the draft plan with its verdict | Status: *"IT107 - Computer Networks added to the plan."* My plan: IT107 — Computer Networks — 3 — Eligible | **PASS** | `07-plan-added.png` |
| 6 | **Submit plan for review** → Yes → OK | Confirmation, then the plan listed as Submitted | *"Submit this plan to your adviser for review?"* → *"Your plan has been submitted…"* → My requests: Plan **21**, Submitted, 1 course, 3 credits | **PASS** | `09-submit-confirm.png`, `10-submitted.png`, `11-my-requests.png` |
| 7 | Sign out; sign in as `adviser02` / `Adviser@123`; **Review submitted course plans**; select Sara's plan | The adviser sees the plan; the requested course and its verdict are shown | Adviser Dashboard; queue: plan 14 (seeded, Lulwa Yaqoob) and **plan 21 — Sara Ahmed Jassim — 1 course — 3 credits — 2026-12-23 16:42**; Courses requested: IT107 — Computer Networks — 3 — Eligible | **PASS** | `13-welcome-adviser.png`, `14-adviser-dashboard.png`, `15-review-queue.png`, `16-review-plan-selected.png` |
| 8 | Type a remark → **Approve plan** → Yes → OK | A remark is required; approval stored; the queue empties | Remark typed; *"Are you sure you want to approve plan #21?"* → *"Plan #21 has been approved…"* → *"Nothing is awaiting your decision."* | **PASS** | `17-remark-typed.png`, `18-approve-confirm.png`, `19-approved.png`, `20-review-after-approval.png` |
| 9 | Open `SCAIS-audit.log` next to `SCAIS.exe` | Two audit lines written by the audit observer — nothing on the review screen writes the file | `2026-12-23 16:42:49 \| request 21 \| student 2 \| Submitted \| courses 1 \| credits 3` and `2026-12-23 16:43:09 \| request 21 \| student 2 \| Approved \| courses 1 \| credits 3` | **PASS** | `21-audit-log.png` |
| 10 | Sign in again as `student02`; **View my messages**; **Mark all as read**; open **My record** | Unread count; the approval and the remark; IT107 now Pending | *"2 unread message(s)"*; *"Course plan #21 was approved. Remark: Approved. Good choice - IT107 also opens IT220 next semester."* and *"Course plan #21 was submitted to your adviser for review."*; after marking read, *"No unread messages"*; My record adds **IT107 — Semester 2, 2026 — Pending** (summary: *3 completed, 1 in progress, 2 pending*) | **PASS** | `23-student-dashboard-unread.png`, `24-messages.png`, `25-messages-marked.png`, `26-messages-after-read.png`, `27-record-pending-it107.png` |

---

## 2. Administrator screens

| Screen | Expected | Observed | Result | Screenshot |
|---|---|---|---|---|
| Administrator dashboard | A different menu, filtered by capability flags | Manage user accounts · Assign advisees to advisers · Maintain course catalogue · Maintain prerequisite rules · Reports | **PASS** | `29-admin-dashboard.png` |
| Manage user accounts | Accounts with role and active flag | Grid populated; *"40 account(s) loaded."* | **PASS** | `30-user-accounts.png` |
| Course catalogue — Courses | The 30 catalogue courses | Grid populated, core and track columns correct | **PASS** | `31-catalogue-courses.png` |
| Course catalogue — Rules | The prerequisite and corequisite rules | 22 rules, including **IT221 requires IT220** and IT220 requires IT107 | **PASS** | `32-catalogue-rules.png` |
| Assign advisees to advisers | Students with their track and adviser | *"30 student(s), 8 adviser(s), 2 student(s) without an adviser."* | **PASS** | `33-assign-advisees.png` |
| Reports — Student course progression | Progression of the chosen student | *"Student course progression - Abdulla Rashid: 4 completed, 1 in progress, 1 pending, 13 credit hours earned."* — 6 rows | **PASS** | `34-reports-progression.png` |
| Reports — Prerequisite compliance | Every blocked student, the missing course and the rule type | Report selector switched to *Prerequisite compliance*; *"480 row(s) in the report."* | **PASS** | `35-reports-compliance.png` |

---

## 3. What this run demonstrates for the rubric

- **Single login screen and role redirect** — the same form signs in a student, an adviser and an administrator, and each lands on their own dashboard (steps 2, 7 and the administrator run).
- **Eligibility validation that blocks or warns, with a reason** — step 4: the blocked courses name the exact missing subject, and the rules read the database, not hard-coded values.
- **Status tracking** — completed, in progress and pending are visible before the plan is approved (step 3) and the approved course appears as pending afterwards (step 10).
- **Observer pattern, end to end** — steps 8–10 and the audit log: the review screen writes neither the message nor the log; the two observers do.
- **Consistency** — every screen shares one theme; the three dashboards share one shell.

## 4. Defects found by this run, and fixed

The application had never been executed before this run. The run found and fixed:

1. **Dashboard layout** — the header, profile strip and menu overlapped, and the first menu item was hidden. The docked Fill panel was added last; docking resolves backwards, so it now goes to the front of the z-order. Same correction in the two tabbed forms.
2. **Grids wider than their tab page** — a `TabPage` starts at 200 × 100, so anchored grids measured their gaps against that size. The pages are pre-sized before the anchored children are added.
3. **"My plan" and "Courses requested" grids were blank** — the grids bound to the domain line objects directly; both now bind to a small projected row type, as the other grids in the project already did.
4. **A submitted plan did not reach the student's adviser** — loading a student account never attached the student's adviser, so the plan was saved with no adviser. The adviser account is now joined and attached, and a student with no adviser is told clearly that a plan cannot be started.
5. **"Plan #0" in the notification and the audit line** — the observers fired before the plan had its database key. The plan is stored first, then the transition is announced, then the stored state is updated.
6. **"Blocked: Blocked: …"** — the validator added the marker that the rule had already added. The marker is stripped before the reasons are joined.
7. **Login screen hint clipped** — the form's client size was smaller than the demonstration-accounts hint; enlarged.

## 5. Not covered by this run

Stated so that the evidence is not read as wider than it is:

- **Reject plan** was not exercised (the same code path as Approve, with the opposite outcome).
- **Add / update / delete** on the user, course and rule screens, and the **Assign** action itself, were opened and inspected but not submitted.
- **Print** and **Export to CSV** on the reports screen were not exercised; the reports were run and displayed.
- The two seeded students **without an adviser** (student29, student30) were not signed in; their "no adviser" message is the guard added in fix 4.