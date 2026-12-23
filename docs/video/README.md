# Demonstration Video — Slides and Screenshots

This folder holds the slide deck for the demonstration video and the screenshots it uses.
Every screenshot is a real capture of SCAIS running on Windows 11 (the same run recorded in
`deliverables/S1G1/01 Project Report/Test Evidence.md`).

| File | What it is |
|---|---|
| `slides.html` | The slide deck — 27 slides. Open it in a browser, press **F11** for full screen, and move with **←** and **→**. Every slide carries the words to read in a blue band at the bottom. |
| `Script.md` | **The script by slide number** — a table of all 27 slides, then one block per slide with the number, what the slide shows and the exact words to read. |
| `Script.html` | The same script as a printable page (open in a browser, Print → Save as PDF). |
| `screenshots/` | The 35 captures taken during the test run (`01-login.png` … `35-reports-compliance.png`). |

---

## How to record with the slides

1. Open `slides.html` in Chrome, Edge or Brave. Press **F11** (full screen). The slide number is
   in the bottom-right corner (`12 / 27`), so you can see where you are.
2. Start OBS (Display Capture + microphone, 1920 × 1080, 30 fps, MP4).
3. Read the blue **READ ALOUD** band at the bottom of each slide. It is the script: the same
   words as `docs/09-demo-video-runbook.md`, cut into slide-sized pieces. The same text is in
   `Script.md` / `Script.html`, numbered "Slide 1" … "Slide 27" if you would rather read from
   a separate page.
4. Move on with **→**. Take your time; the slides hold the facts you need.

The slides are the narration. If you also want to show the application live, keep the app
window and the slides side by side — or record the live actions in the order of the runbook
(`docs/09-demo-video-runbook.md`) and use the slides for the explanation.

## The script, slide by slide (`Script.md`)

`Script.md` opens with a one-line-per-slide table (number, what the slide is, words, seconds at
150 words a minute) and then repeats the script as one block per slide:

```
## Slide 12 - Student - eligibility
**Slide shows:** IT221 is blocked — the reason names the missing prerequisite: IT220 Advanced Networking
> IT221 Networking and Data Communications 2 shows blocked, and the reason names the missing
  course: IT220 Advanced Networking. IT220 itself is blocked because IT107 Computer Networks
  is not completed. ...
```

So both directions work: the slide number is on the slide (bottom-right, `12 / 27`), and the
script tells you which slide each paragraph belongs to.

## What each slide shows

Slides 1–3 carry the project overview (problem, roles, functions). Slides 4–7 show the UML
design: the use case diagram, the domain class diagram, the services / interfaces / data-layer
class diagram and the ERD — the same PNGs as `ea/diagrams/`. Slides 8–21 are the student and
adviser story with the captured screens. Slides 22–24 are the administrator screens. Slides
25–26 are the code (Singleton, Observer, Strategy; encapsulation, inheritance, polymorphism).
Slide 27 is the close with the stated limitations.

## Re-taking a screenshot

Every shot is a capture of the unmodified application. If a screenshot has to be replaced,
follow `docs/09-demo-video-runbook.md` Part 1 to reset the data, then reproduce the scene and
save it over the same file name so `slides.html` keeps working.

## Printing the slides

`slides.html` has print styles: use the browser's **Print → Save as PDF** and each slide is
placed on its own page.