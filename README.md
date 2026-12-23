# IT7006 Object Oriented Design — Group Project

**System:** SCAIS — *Smart Course Advising Information System*
**Client:** Bahrain Institute of Technology (BIT)
**Course:** IT7006 Object Oriented Design (35% of semester grade)
**Submission date:** 23 December 2026
**Weight:** 100 marks across 6 rubric sections (11 assessed tasks)

---

## 1. What this repository is

This repository is the **single source of truth** for the group project. It holds:

| Folder / file | Contents |
|---|---|
| `Project Folder-20261014/` | The official assessment paperwork issued by the tutor |
| `docs/` | The team's plan, design specifications, report working drafts and the Word report in `docs/report/word/` |
| `src/` | The Visual Studio C# solution |
| `ea/` | The Sparx Enterprise Architect project files (`SCAIS.EAP`, `useCase.EAP`, `sequenceDiagrams.EAP`), the XML to import (`ea/import/`) and the exported diagram images (`ea/diagrams/`) |
| `deliverables/` | The submission folder `S1G1/`, the zip helper and the demo video |

> **Team rule:** nobody commits directly to `main`. Every member works on
> `feature/<area>-<initials>` and opens a pull request so the **Lead Integrator**
> can review before it lands. This is what makes the "work distribution plan"
> defensible at marking time.

---

## 2. The business case in one paragraph

BIT is launching SCAIS to help faculty advisers guide advisees efficiently. The
system must recommend and **validate** course selections against each student's
academic history, specialization, **prerequisites** and **corequisites**, and
block or warn a student who is not eligible. It must support three roles
(Administrator, Adviser, Student) behind a **single login screen**, track each
course as *completed / in-progress / pending*, and produce academic-planning
reports.

---

## 3. Technology stack (fixed by the brief)

| Layer | Technology |
|---|---|
| CASE / UML / MDD | Sparx Enterprise Architect |
| Frontend | C# — Windows Forms (.NET Framework 4.8) |
| Backend / Data | SQL Server LocalDB (ADO.NET) |
| IDE | Visual Studio |

---

## 4. Non-negotiable deliverables

1. **Design document** — one EA project file containing Use Case, Class, Sequence diagrams, the ERD, and the design-pattern diagrams.
2. **C# project** — fully generated classes, well commented, Windows Forms UI, LocalDB database file inside the project.
3. **Report** — following `Project Folder-20261014/Report Template.pdf`.
4. **Demo video**.
5. **Work distribution plan** (submitted with the project).
6. **Minimum 15 mock records in every table.**

Submission zip must be named `S1G1` (Stream 1, Group 1) and contain: Project Report, EA Project File, C# Project File, Demo Video File.

---

## 5. Where to start

### The plan and the design
1. [`docs/01-full-marks-plan.md`](docs/01-full-marks-plan.md) — the master plan and rubric→evidence map.
2. [`docs/05-work-distribution.md`](docs/05-work-distribution.md) — who owns what.
3. Design specs: [`docs/02-architecture-and-class-design.md`](docs/02-architecture-and-class-design.md), [`docs/03-database-design.md`](docs/03-database-design.md), [`docs/04-design-patterns.md`](docs/04-design-patterns.md).

### The working application
4. [`docs/08-windows-first-run-and-test.md`](docs/08-windows-first-run-and-test.md) — **start here to run it.** Pre-flight checklist, the nine-step demonstration path, the screenshot checklist, and the five most likely first-run failures with their fixes.
5. [`src/SCAIS/README.md`](src/SCAIS/README.md) — the application's own README: architecture, credentials and the demonstration script.
6. [`docs/07-verification.md`](docs/07-verification.md) — what was verified and how, including the database checks run against a live engine.
7. [`docs/09-demo-video-runbook.md`](docs/09-demo-video-runbook.md) — the recording runbook and the read-aloud script for the demonstration video, screen by screen. The same document is also saved as [`09-demo-video-runbook.html`](docs/09-demo-video-runbook.html) (open in a browser, print to PDF) and [`09-demo-video-runbook.docx`](docs/09-demo-video-runbook.docx).
8. [`docs/video/slides.html`](docs/video/slides.html) — the **slide deck for the video**: 27 slides with the words to read in a band on each slide, and the 35 screenshots of the test run in [`docs/video/screenshots/`](docs/video/screenshots). Open it in a browser and press **F11**. The script is also written out per slide in [`docs/video/Script.md`](docs/video/Script.md) (and print-ready as [`Script.html`](docs/video/Script.html)) — Slide 1 to Slide 27.

### The diagrams (for redrawing in Enterprise Architect)
9. [`docs/uml/README.md`](docs/uml/README.md) — the diagram index and the EA redraw guide.
10. The twelve diagram sources are in [`docs/uml/`](docs/uml), each with an element checklist. Rendered PNGs are in [`docs/uml/png/`](docs/uml/png). The Enterprise Architect projects and their exported PNGs are in [`ea/`](ea).
11. [`docs/uml/07-consistency-checklist.md`](docs/uml/07-consistency-checklist.md) — the two consistency marks.

### The report
12. [`docs/report/README.md`](docs/report/README.md) — the assembly guide, mapping each section to its marks.
13. Sections 1 to 7 follow the official template exactly. The Word report is in [`docs/report/word/`](docs/report/word).

### The submission package
14. [`deliverables/README.md`](deliverables/README.md) — what goes in the submission and how the zip is built. The package itself is [`deliverables/S1G1/`](deliverables/S1G1): the report, the test evidence and screenshots, the EA project files, the C# project, and the placeholder for the video.
15. [`deliverables/make-S1G1-zip.ps1`](deliverables/make-S1G1-zip.ps1) — once the video is saved in `04 Demo Video`, this script rebuilds `deliverables/S1G1.zip`.
16. [`deliverables/S1G1/01 Project Report/Test Evidence.md`](deliverables/S1G1/01%20Project%20Report/Test%20Evidence.md) — the nine-step test run, expected against observed, with the screenshot for each step.

### Earlier drafts
17. [`docs/06-report-structure.md`](docs/06-report-structure.md) — the original report guide, superseded by `docs/report/`.

---

## 6. Academic integrity

The assessment cover sheet states that **the use of generative AI tools is strictly prohibited**.
All UML diagrams, source code and report prose in this repository must be
produced and understood by the team members themselves. Each member must be able
to explain *any* part of the system, not only their own, during the progress check.

`docs/uml/` contains diagram **sources** rather than a finished Enterprise Architect file: the
team must redraw every diagram in EA, which is both a requirement of the brief and a way of
ensuring the model is understood rather than accepted.
