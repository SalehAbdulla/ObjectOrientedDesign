# Deliverables — the submission package

The `S1G1/` folder in here is the submission package itself: **Stream 1, Group 1**.
The brief asks for one zip named `S1G1` containing four items:

| # | Item | In `S1G1/` |
|---|---|---|
| 1 | Project Report | `01 Project Report/SCAIS Project Report.docx` |
| 2 | EA Project File | `02 EA Project File/SCAIS.EAP` (with the two supporting EA projects, the import XML and the exported diagram images) |
| 3 | C# Project File | `03 C# Project/SCAIS/` — the Visual Studio solution, the database file `SCAIS.mdf` and the application README |
| 4 | Demo Video File | `04 Demo Video/S1G1-demo-video.mp4` — **to be recorded** |

It also carries the **test evidence** (`Test Evidence.md` and the `Screenshots/` folder) and the
**work distribution plan**, because the brief asks for the plan to be submitted with the project.

---

## Two scripts, three sources

The copies inside `S1G1/` are build output and are git-ignored — they are assembled from the
files that are tracked where they live (`docs/`, `ea/`, `src/`, `docs/video/`). Run the two
scripts in this order whenever something changes:

```
powershell -ExecutionPolicy Bypass -File deliverables\build-S1G1-folder.ps1
powershell -ExecutionPolicy Bypass -File deliverables\make-S1G1-zip.ps1
```

`build-S1G1-folder.ps1` rebuilds the `S1G1` folder from the repository.
`make-S1G1-zip.ps1` zips it to `deliverables/S1G1.zip` and warns if the video is still missing.

---

## The one manual step left: record the video

1. Open `docs/video/slides.html` in a browser (F11 for full screen) — read the blue band on
   each slide. The same script with the recording setup is `docs/09-demo-video-runbook.md`.
2. Record the screen and your voice (OBS Studio, 1920 x 1080, 30 fps, microphone on).
3. Save the finished file as **`S1G1-demo-video.mp4`** in `S1G1/04 Demo Video/`.
4. Run the two scripts above (or just the zip script — it takes the video from that folder):

```
powershell -ExecutionPolicy Bypass -File deliverables\make-S1G1-zip.ps1
```

That produces **`deliverables/S1G1.zip`** with `S1G1/` at the root of the archive.
The script refuses to run if any of the four folders is missing, and warns you if the
video is not in `04 Demo Video` yet.

---

## What is in each folder

### 01 Project Report

- `SCAIS Project Report.docx` — the report written against the official template
  (`Project Folder-20261014/Report Template.pdf`).
- `Test Evidence.md` — the nine-step test run, expected against actual, with the
  screenshot that proves each step.

### 02 EA Project File

- `SCAIS.EAP` — the Enterprise Architect project with the use case, class, sequence
  diagrams, the ERD, the design-pattern diagrams and the state diagram.
- `useCase.EAP`, `sequenceDiagrams.EAP` — the supporting EA projects.
- `EA import/` — the XML files the diagrams can be imported from.
- `Diagrams (PNG)/` — the exported diagram images.

### 03 C# Project

`SCAIS/` is the complete Visual Studio solution:

- `SCAIS.sln`, `SCAIS\SCAIS.csproj`, `SCAIS\App.config`
- all source files under `SCAIS\Business`, `SCAIS\DataAccess`, `SCAIS\Domain`,
  `SCAIS\Interfaces`, `SCAIS\Observers`, `SCAIS\UI`, and `SCAIS\Program.cs`
- `SCAIS\Database\01_schema.sql`, `02_seed.sql`, **`SCAIS.mdf`** and `SCAIS_log.ldf`
  (the LocalDB data file the brief asks to be inside the project)
- `SCAIS\README.md` — how to build and run, credentials, and the demonstration path

### 04 Demo Video

The folder the video goes into, and it carries the recording material with it:

- `slides.html` — the slide deck (the same 27 slides; open it in a browser, **F11**), with the
  screenshots and the four UML diagrams it shows in `screenshots/` and `diagrams/` beside it
- `Script.md`, `Script.html` — the script numbered by slide
- `S1G1-demo-video.mp4` — **to be recorded**; save it here under that name

### Work Distribution Plan

`Work Distribution Plan.md` — the team's plan from `docs/05-work-distribution.md`, kept
with the submission because the brief asks for it. **Fill in the member names before
submitting** (they are `_TBD_` in the source file).