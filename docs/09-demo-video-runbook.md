# SCAIS Demonstration Video — Recording Runbook and Script

**Project:** SCAIS — Smart Course Advising Information System

**Client and course:** Bahrain Institute of Technology — IT7006 Object Oriented Design

**Group:** S1G1

**Document:** recording runbook and read-aloud script for deliverable 4, the demonstration video

**Length:** about 9 minutes of speech, about 10 minutes with the clicks

## How to use this document

- Work through the parts in order. **Part 1** prepares the machine. **Part 2** is the recording itself. **Part 3** is what to do when something breaks. **Part 4** is what to do after you stop.
- Every scene in Part 2 has the same labels. **SCREEN** is the window that must be visible. **DO** is the clicks. **EXPECT** is what must appear, so you know the step worked. **Read aloud** is the script: read the shaded lines.
- The times are cumulative from the moment the recording starts, and they include the time your hands need to click. Do not rush to catch up; keep the order.
- If you go off-script for a moment, rejoin at the next DO step. Nothing depends on exact wording except the facts in Appendix A.
- Say the lines in your own voice. Rewording is fine. Changing a fact is not.

---

# PART 1 — Prepare the machine before recording

## 1.1 Reset the demonstration data

The demo assumes that student02 has no plan waiting with her adviser, and that the audit log file does not exist yet. If SCAIS has been used on this machine, reset it first.

- Step 1 — Close the SCAIS application and wait about 5 seconds so LocalDB releases the file.
- Step 2 — In File Explorer, delete `src\SCAIS\SCAIS\Database\SCAIS.mdf`
- Step 3 — Delete `src\SCAIS\SCAIS\Database\SCAIS_log.ldf`
- Step 4 — Delete `src\SCAIS\SCAIS\bin\Debug\net48\SCAIS-audit.log`
- Step 5 — Open `src\SCAIS\SCAIS.sln` in Visual Studio, check the toolbar says **Debug** and **Any CPU**, press **F5**, wait for the sign-in window, then close it.
- Step 6 — Wait 5 seconds so LocalDB releases the file again.

The next time the application starts, the schema and the seed data are re-applied automatically, so the data is exactly what this script describes.

## 1.2 Open these windows before recording

- **1. Title slide** — a PowerPoint slide, or a plain text file at about 40pt, reading: SCAIS — Smart Course Advising Information System — Group S1G1 — IT7006.
- **2. Visual Studio** — `SCAIS.sln` loaded, toolbar showing Debug and Any CPU.
- **3. Enterprise Architect** — the SCAIS project open and zoomed to fit, with the use case diagram, the domain class diagram, the services and data class diagram, the ERD and the sequence diagram "Eligibility and submit" ready as tabs.
- **4. SQL Server Object Explorer** — opened from the Visual Studio View menu, expanded to SCAIS, Tables, `dbo.Courses`, with View Data ready.
- **5. VS Code** — the project folder open, the files named in Scene 8 already open as tabs, zoomed in with Ctrl and = two or three times, word wrap on.
- **6. File Explorer** — `src\SCAIS\SCAIS\bin\Debug\net48\`, sorted by Date modified, so `SCAIS-audit.log` appears at the top when it is created.
- **7. Notepad** — empty, ready to open the audit log.

Close or minimise anything personal: mail, chat, other browser tabs, the taskbar tray.

## 1.3 Recorder settings

- **Recorder** — OBS Studio (free) with a scene containing Display Capture and Audio Input Capture for the microphone. Xbox Game Bar (Win and G) also works, but it records only the active window, so keep each window maximised.
- **Resolution and frame rate** — 1920 × 1080 at 30 fps.
- **Output format** — MP4, H.264 video and AAC audio.
- **Cursor** — Capture Cursor on. Optionally turn on the Windows pointer highlight in Settings, Accessibility, Mouse pointer and touch.
- **Notifications** — Settings, System, Notifications: set Focus assist to Priority only, or turn Do not disturb on.
- **Audio** — record 15 seconds, stop, and play it back. You must hear yourself clearly with no clipping. Bad audio costs more marks than a rough visual.

## 1.4 Pre-flight checklist

- [ ] Data reset, in the order in 1.1, with the application opened once and closed
- [ ] Windows 1 to 7 open in the order in 1.2
- [ ] OBS preview shows the screen moving and the microphone meter moving
- [ ] Focus assist on, no chats or mail open
- [ ] 15-second test recording played back and audible
- [ ] One rehearsal of the click path done without recording, then the data reset again

---

# PART 2 — The recording script

Start the recording, take a breath, and go.

## Scene 0 — Title — 0:00 to 0:15

**SCREEN** — the title slide, full screen.

**DO** — nothing. Wait until the recording has run for two or three seconds before you start to speak.

**EXPECT** — the title slide visible and nothing else.

### Read aloud

> Good day. This is group S1G1, and this is SCAIS — the Smart Course Advising Information System — built for the Bahrain Institute of Technology for IT7006, Object Oriented Design.

> In this video we show the problem it solves, the design behind it, the working application, and then the code and the database underneath.

## Scene 1 — The problem and the system — 0:15 to 1:05

**SCREEN** — the report, section 1, Project Overview — or a slide carrying the three problems.

**DO** — scroll slowly while you speak: problem statement first, then objectives, then target users. Do not read the slide aloud; speak the lines below.

**EXPECT** — report section 1 or the three-problem slide visible, text readable.

### Read aloud

> Bahrain Institute of Technology advises students on which subjects to register for by hand. That causes three problems.

> Prerequisite checking is manual and slow, so a single missed rule lets a student register for a subject they cannot pass. Students then take subjects they are not eligible for, waste a semester, and occupy a seat another student could have used. And there is no single view of a student's academic position.

> SCAIS solves all three. It validates every requested subject against its prerequisites and corequisites, and blocks or warns the student with a specific reason.

> It gives administrators, advisers and students one login screen, and redirects each of them to the dashboard for their role. It tracks every subject as completed, in progress or pending. And it produces two planning reports: course progression, and prerequisite compliance.

## Scene 2 — The design — 1:05 to 2:00

**SCREEN** — Enterprise Architect, or the exported diagrams.

**DO** — show the diagrams in this order, pausing about 10 seconds on each: use case diagram, domain class diagram, services and data class diagram, ERD, sequence diagram "Eligibility and submit".

**EXPECT** — each diagram visible and not cut off.

### Read aloud

> Here is the design. The use case model has three actors — administrator, adviser and student — and twenty-one use cases.

> The domain model is where the object-oriented design lives. User is an abstract class, and Student, Adviser and Administrator inherit from it, each overriding the same profile and dashboard methods. CourseRequest is the aggregate for a course plan, holding CourseRequestLine objects, and Enrollment records one course's status as completed, in progress or pending.

> Beside the domain are the service classes that run the use cases, the interfaces they depend on, and the data layer: eight repositories over one database manager.

> The database has thirteen tables in third normal form, with at least fifteen seeded rows in every table.

> And this is the sequence for an eligible course being submitted: the screen calls the advising service, the service validates through the rule pipeline, and the plan is stored.

## Scene 3 — Build, run, sign in — 2:00 to 2:50

**SCREEN** — Visual Studio, then the SCAIS sign-in window.

**DO** — press **F5** and wait for the sign-in window. Type `student02` and a wrong password such as `wrong`, press **Sign in**. Then correct the password to `Student@123`, press **Sign in**, read the welcome message, press **OK**.

**EXPECT** — the red status line says "The username or password is not correct." Then the welcome message shows "Student - Networking - GPA 3.15" and "Opening the Student Dashboard". Then the student dashboard opens with "No unread messages" at the top right and "Signed in as student02." in the status bar.

### Read aloud

> Here is the solution, running from Visual Studio. On start-up the application checks its database — a LocalDB data file inside the project — and rebuilds it from the embedded schema and seed scripts if it is missing.

> This is the only screen every role can open. A wrong password and an unknown username give the same message, so the screen never reveals which accounts exist.

> Now I sign in as student02 — Sara Ahmed Jassim, on the Networking track. The welcome message is produced by the Student class overriding the User class's profile method: the sign-in screen holds a User reference and never asks which subclass it has. And the application has redirected me to the student dashboard.

## Scene 4 — Student: record, eligibility, submit — 2:50 to 4:30

**SCREEN** — the student dashboard, then "My academic record".

**DO** — on the dashboard press **My academic record and course plans**. On the **My record** tab, point at the summary line and at the Status column, then at the in-progress and pending rows. Switch to the **Eligible courses and new plan** tab. Find IT221 and point at Blocked and the Explanation column. Then point at IT220 and its Explanation. Select the row **IT107 Computer Networks** and press **Add selected to plan**. Press **Submit plan for review**, confirm Yes, press OK on the confirmation, then open the **My requests** tab and point at the new row.

**EXPECT** — on My record, a summary of earned and in-progress credits and rows marked Completed with grades, InProgress, and Pending. On the eligible tab, IT221 Networking and Data Communications 2 marked Blocked with the explanation naming IT220 Advanced Networking, and IT220 Advanced Networking marked Blocked with the explanation naming IT107 Computer Networks. After Add, the status line reads "IT107 Computer Networks added to the plan." and the My plan grid has one row. After Submit, a message box confirms the plan was submitted and the My requests tab shows the plan as Submitted.

### Read aloud

> The first tab is my whole academic record. The summary counts my credits by status, and the grid shows the status tracking the brief asks for: completed courses with their grades, the course in progress this semester, and courses still pending. The screen does no arithmetic — the report service builds it.

> The second tab is the recommendation and the warning. Every course in my track and the core subjects is listed with the verdict of five eligibility rules: already completed, specialisation, credit limit, prerequisite and corequisite.

> IT221 Networking and Data Communications 2 shows blocked, and the reason names the missing course: IT220 Advanced Networking. IT220 itself is blocked because IT107 Computer Networks is not completed.

> The rules are separate classes behind one interface. The validator runs all of them and reports every failure at once.

> Now I select an eligible course, IT107 Computer Networks, and add it to my plan. The plan at the bottom is the draft I am building.

> Submitting calls the advising service. The service attaches the observers to the plan before the plan announces its own status change — so the confirmation message was written by the notification observer, and the audit observer has written a log line, without the screen or the plan knowing either of them exists. The plan now appears in my requests as submitted, waiting for my adviser.

## Scene 5 — Adviser: review, approve, audit log — 4:30 to 5:50

**SCREEN** — the sign-in window, the adviser dashboard, "Course plans awaiting your decision", then File Explorer and Notepad.

**DO** — close the record screen, press **Sign out** and confirm. Sign in as `adviser02` with `Adviser@123`, press OK on the welcome. Press **Review submitted course plans**. Select the row whose Student is **Sara Ahmed Jassim** (the queue also holds one earlier seeded plan, plan 14 for Lulwa Yaqoob). Point at the Courses requested grid. Click the remark box and type: `Approved. Good choice - IT107 also opens IT220 next semester.` Press **Approve plan**, confirm Yes, press OK. Close the review screen, switch to File Explorer on `bin\Debug\net48\`, double-click `SCAIS-audit.log`, and point at the last line in Notepad.

**EXPECT** — after signing in as adviser02 the status bar reads "Signed in as adviser02." and the top right shows an unread message. The review screen lists two plans in plan order: plan 14 **Lulwa Yaqoob** (the seeded plan) and plan 21 **Sara Ahmed Jassim** — 1 course, 3 credits, submitted today. After approving Sara's plan, a message box says the plan has been approved, the queue drops to the seeded plan ("1 plan(s) awaiting your decision."), and `SCAIS-audit.log` appears in the folder with two lines — the submission and the approval — each naming request 21, student 2, courses 1, credits 3.

### Read aloud

> I sign out, and sign in as adviser02, Dr Ahmed Al Khalifa, who is student02's adviser.

> In the review screen I select Sara's plan and see the courses she requested, with the same eligibility verdicts shown to me.

> I type a remark and press Approve. The remark is required, because the domain model refuses a decision without one — the student has to be told why. Approving attaches the observers and lets the plan approve itself, and then the service creates a pending enrolment for every eligible approved course.

> And this is the Observer pattern working end to end. Nothing on that review screen writes a log file: the audit observer does. Its line records the timestamp, the request, the student, the new status, the course count and the credit total.

## Scene 6 — Student sees the decision — 5:50 to 6:30

**SCREEN** — the student dashboard, "My messages", "My academic record".

**DO** — close Notepad, return to SCAIS, press **Sign out**, sign in again as `student02` with `Student@123`. Point at the top right of the dashboard. Press **View my messages**, point at the new message and read the remark, press **Mark all as read**, press Close. Press **My academic record and course plans** and, on the **My record** tab, point at the new IT107 row marked Pending.

**EXPECT** — "2 unread message(s)" at the top right; the messages grid has two new rows — the submission notice ("Course plan #21 was submitted to your adviser for review.") and the approval carrying the remark; after Mark all as read the label shows "No unread messages"; the My record grid now includes IT107 Computer Networks with status Pending, and the summary counts two pending courses.

### Read aloud

> Back as student02, the dashboard now reports an unread message. It was written by the second observer, the notification observer, at the moment the plan was approved — the review screen knows nothing about it. The message carries my adviser's remark.

> And in my academic record, IT107 now appears as pending for the coming semester, because approving the plan created a pending enrolment for each eligible course. That is the status tracking requirement closing the loop.

## Scene 7 — Administrator: catalogue, rules, reports — 6:30 to 7:40

**SCREEN** — the administrator dashboard, user accounts, the course catalogue and rules, assign advisees, and reports.

**DO** — press **Sign out**, sign in as `admin` with `Admin@123`. Press **Manage user accounts**, point at the Role and Active columns, then Close. Press **Maintain course catalogue**, show the **Courses** tab, then the **Rules** tab, and point at the IT221 row, then Close. Press **Assign advisees to advisers**, point at the grid, then Close. Press **Reports**: with **Student course progression** selected, choose Sara Ahmed Jassim, press **Run report**, then change the report drop-down to **Prerequisite compliance**, press **Run report**, point at a blocked row, optionally press **Export to CSV** and show the saved file, then Close.

**EXPECT** — the administrator dashboard lists Manage user accounts, Assign advisees to advisers, Maintain course catalogue, Maintain prerequisite rules, and Reports. The Rules tab includes the row where IT221 requires IT220. The progression report shows Sara's completed, in-progress and pending rows. The compliance report lists blocked students with the missing course and the rule type.

### Read aloud

> As administrator I get a different dashboard. The menu items are filtered by this account's capability flags, not by a test of the role.

> I can maintain user accounts — create, edit and deactivate. I can maintain the course catalogue, and the prerequisite and corequisite rules. The rules tab is where the rule that blocked IT221 is stored: IT221 requires IT220. And I can assign advisees to advisers.

> Then the two reports. The student course progression report summarises where one student stands. The prerequisite compliance report lists the students who cannot take a course, and the exact subject blocking them. Both run through the same report service the other screens use, so a report can never disagree with what a student or an adviser sees.

## Scene 8 — The database and the code — 7:40 to 9:10

**SCREEN** — SQL Server Object Explorer, then VS Code.

**DO** — in SQL Server Object Explorer expand SCAIS and Tables, point at the list, open **View Data** on `dbo.Courses` and point at the rows. Switch to VS Code and open, in this order, pointing at the named members only: `Domain\User.cs`, `Domain\Student.cs`, `Domain\Enrollment.cs`, `Domain\CourseRequest.cs`, `Business\EligibilityValidator.cs`, `Observers\StudentNotificationService.cs` and `Observers\AuditLogService.cs` side by side, `DataAccess\DatabaseManager.cs`, then `Interfaces\IEligibilityRule.cs` and `Business\PrerequisiteRule.cs`.

**EXPECT** — the thirteen tables under SCAIS and data visible in View Data; in VS Code, code large enough to read at 1080p.

### Read aloud

> Underneath is a SQL Server LocalDB database, stored as a data file inside the Visual Studio project. Thirteen tables in third normal form, at least fifteen seeded records in every table, including the join tables.

> The application reads and writes it through eight repository classes, and every connection comes from one sealed DatabaseManager with a private constructor — the Singleton pattern.

> In the code: User is abstract, its password field is private, and the hash is exposed only through an internal accessor that the data layer needs. Enrollment encapsulates its state: the status has no public setter, and changes only through MarkCompleted. Student overrides the profile summary that the sign-in screen called through a User reference — that is polymorphism.

> CourseRequest is the Observer subject. Attach and Detach add and remove listeners, and NotifyObservers calls both after a status change. The two observers sit behind one interface, which is how approving a plan both writes the student's message and writes the audit line.

> EligibilityValidator is the Context of the Strategy pattern. It loops over rules behind IEligibilityRule — here the prerequisite rule, which reads the Prerequisites table — so a new rule is one new class and one line in CreateDefaultRules, and the validator itself never changes.

> DatabaseManager is sealed, with a private constructor and one static Instance property, and it is the single place that knows the connection string.

## Scene 9 — Close — 9:10 to 9:40

**SCREEN** — the title slide again, or the report's conclusion section.

**DO** — let the last screen sit for two seconds, then stop the recording.

**EXPECT** — the recording stopped cleanly.

### Read aloud

> To close, the limitations, which the report states openly. The password hash uses a fixed salt, and session state is held in a static class, so SCAIS runs one signed-in user at a time. Both are correct for a single-user desktop application, and both would change for the web and mobile front ends the institute has planned — which is exactly why the business logic lives in its own classes rather than in the forms.

> Thank you for watching.

---

# PART 3 — If something goes wrong while recording

Stop the take, fix it, reset the data and start again. Do not narrate around a problem.

- **The student already has a plan in the adviser queue** — the data was not reset. Do section 1.1 and start again.
- **IT221 is not shown as Blocked, or the missing course is different** — the wrong account or an edited database. Sign in again as `student02` and check the sign-in screen names Sara Ahmed Jassim. If the database was edited, delete SCAIS.mdf and SCAIS_log.ldf as in 1.1 and let it rebuild.
- **The audit log already has old lines** — delete `bin\Debug\net48\SCAIS-audit.log` before the take, as in 1.1 step 4.
- **A file is locked when you try to delete the database** — the application is still open, or LocalDB is still releasing the file. Close SCAIS, wait 5 seconds, try again.
- **A message box reads "SCAIS could not prepare its database"** — LocalDB is stopped. In a command prompt run `sqllocaldb start MSSQLLocalDB` and try again.
- **A grid looks empty on a screen** — close the screen and open it again from the dashboard menu; the screens reload their data when they open.
- **You misspoke** — do not restart the whole video. Stop, take a breath, repeat the sentence, and note the time so it can be cut later. Only the facts in Appendix A must be right.

---

# PART 4 — After you stop recording

- **Watch the whole recording once** before exporting. Check that the pointer is visible, the code and diagrams are readable, your voice is audible, and no notification or private window appears.
- **Export** MP4, 1920 × 1080, with audio. Keep the original recording until the exported file has been checked.
- **Name** the file `S1G1-demo-video.mp4`.
- **Put it in the submission.** The `S1G1` zip contains the report, the Enterprise Architect project file, the C# project and this video. If the zip cannot take the video, upload the video where the brief asks and record the link in `deliverables/`.
- **Record the file name or link** in `deliverables/` so the team can find it at marking time.

---

# Appendix A — Facts you must get right

- **Demo student** — `student02` / `Student@123`, Sara Ahmed Jassim, StudentId 2, Networking track, GPA 3.15.
- **Her adviser** — `adviser02` / `Adviser@123`, Dr. Ahmed Al Khalifa, AdviserId 2.
- **Administrator** — `admin` / `Admin@123`, System Administrator.
- **Her record before the demo** — Completed: IT101, IT102, IT103 with grades; In progress: IT104 Programming Fundamentals; Pending: IT105 Data Structures.
- **Why IT221 is blocked** — IT221 Networking and Data Communications 2 requires IT220 Advanced Networking, which she has not completed.
- **Why IT220 is blocked** — IT220 Advanced Networking requires IT107 Computer Networks (and IT103 Unix System).
- **The course added in the demo** — IT107 Computer Networks, 3 credits; after approval it appears in her record as Pending.
- **The five eligibility rules** — Already Completed, Specialization, Credit Limit (18 credits per semester), Prerequisite, Corequisite.
- **Database** — 13 tables, third normal form, at least 15 seeded rows in every table.
- **Audit log path** — `src\SCAIS\SCAIS\bin\Debug\net48\SCAIS-audit.log`, next to SCAIS.exe.
- **Audit log line** — date and time, request number, student, new status, course count, credits.
- **Do not claim** — no e-mail is sent, no web or mobile front end exists yet, one signed-in user at a time, eligibility rules are registered in code.

# Appendix B — The 90-second version

Use this only if the brief limits the length.

- **0:00** Title slide — "SCAIS — Smart Course Advising Information System, group S1G1, IT7006."
- **0:10** Sign in as `student02` to the student dashboard — "One login screen for three roles; a student is redirected to the student dashboard."
- **0:25** Eligible courses tab, then My record tab — "Completed, in progress and pending courses; the rules block IT221 because IT220 Advanced Networking is its prerequisite, and IT220 because IT107 is missing."
- **0:50** Add IT107, then Submit plan for review — "An eligible course is added, and the plan is submitted to the adviser."
- **1:05** Sign in as `adviser02`, Review submitted course plans, approve with a remark, then the audit log — "The adviser approves with a remark; the observers write the message and this audit line, and neither the screen nor the plan knows they exist."
- **1:25** Sign in as `student02`, View my messages, record tab — "The student reads the remark, and IT107 now appears as pending."
- **1:40** Sign in as `admin`, Reports, both reports — "The administrator produces the progression and the compliance report."
- **1:55** SQL Server Object Explorer, then `CourseRequest.cs` — "Thirteen normalised tables, and the Observer subject with its two observers."

# Appendix C — Which scene proves what

- **Rubric 1, Project Overview, 10 marks** — Scene 1, and the opening of Scene 0.
- **Rubric 2, UML Design, 25 marks** — Scene 2.
- **Rubric 3, Object-Oriented Concepts, 25 marks** — Scene 3 for polymorphism, Scene 4 for encapsulation and abstraction, Scene 8 for inheritance, interfaces and polymorphism in code.
- **Rubric 4, Design Patterns and ERD, 20 marks** — Scene 5 and Scene 6 for Observer, Scene 8 for Strategy, Singleton, the ERD and the tables.
- **Rubric 5, User Interface and System Implementation, 10 marks** — Scenes 3 to 7: the whole application.
- **Rubric 6, Data Layer and Database, 10 marks** — the opening of Scene 8: tables, repositories, and the data file inside the project.

# Appendix D — Rehearsal read-through and word counts

Read the whole script aloud once, without clicking, to find the phrases that trip you. Approximate spoken words per scene at about 150 words a minute:

- **Scene 0** — 35 words, 15 seconds.
- **Scene 1** — 140 words, 55 seconds.
- **Scene 2** — 150 words, 60 seconds.
- **Scene 3** — 120 words, 50 seconds.
- **Scene 4** — 210 words, 90 seconds.
- **Scene 5** — 170 words, 70 seconds.
- **Scene 6** — 85 words, 40 seconds.
- **Scene 7** — 150 words, 60 seconds.
- **Scene 8** — 230 words, 90 seconds.
- **Scene 9** — 75 words, 35 seconds.
- **Total** — about 1,365 spoken words: about 9 minutes of speech, about 10 minutes with the clicks.

If that is longer than the brief allows, cut Scene 2 to one sentence, skip the user-account and assign-advisees visits in Scene 7, and use Appendix B for the demo itself.