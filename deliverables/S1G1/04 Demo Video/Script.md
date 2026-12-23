# SCAIS - Demonstration Video Script, slide by slide

Every slide of [`slides.html`](slides.html) carries its own words in the blue band at the
bottom. This document is the same script **with the slide number written next to each
block**, so you can rehearse or read from paper without hunting on the slide.

- **Slide deck:** `docs/video/slides.html` (open in a browser, **F11** for full screen,
  Right arrow for the next slide, Left arrow for the previous one; the bottom-right corner shows `n / 27`).
- **Reading pace:** the seconds below assume about 150 words a minute.
- **Total:** 1217 words, about 8 minutes 7 seconds of speech.
- **Recording plan, clicks and troubleshooting:** `docs/09-demo-video-runbook.md`.

| Slide | What the slide is | Words | About |
|---|---|---|---|
| **1** | SCAIS | 54 | 22 s |
| **2** | Project overview - Course advising at BIT is done by hand — and that causes three problems | 71 | 28 s |
| **3** | The solution - SCAIS — one system, three roles, validated choices | 65 | 26 s |
| **4** | UML design · use cases - Three actors, twenty-one use cases | 21 | 8 s |
| **5** | UML design · domain model - User is abstract — Student, Adviser and Administrator inherit from it | 53 | 21 s |
| **6** | UML design · services, interfaces, data layer - Services talk to interfaces — the data layer is eight repositories | 27 | 11 s |
| **7** | Database design - Thirteen tables, third normal form, fifteen or more seeded rows in every table | 18 | 7 s |
| **8** | Live demonstration · sign in - One login screen for every role | 43 | 17 s |
| **9** | Live demonstration · sign in - Student sign-in — the welcome message is produced by the Student class | 52 | 21 s |
| **10** | Student · academic record - Completed, in progress and pending — in one place | 52 | 21 s |
| **11** | Student · eligibility - Five rules give every course a verdict — with the reason | 55 | 22 s |
| **12** | Student · eligibility - IT221 is blocked — the reason names the missing prerequisite: IT220 Advanced Networking | 42 | 17 s |
| **13** | Student · course plan - An eligible course is added to the plan | 26 | 10 s |
| **14** | Student · submitting the plan - Submit plan for review — the observers react to the status change | 52 | 21 s |
| **15** | Student · my requests - The plan is now in the adviser's queue | 13 | 5 s |
| **16** | Adviser · dashboard - Adviser sign-in — a different dashboard, filtered by capability | 33 | 13 s |
| **17** | Adviser · review - Review submitted course plans | 22 | 9 s |
| **18** | Adviser · approve - A remark is required — the domain model refuses a decision without one | 51 | 20 s |
| **19** | Design pattern · Observer, end to end - Nothing on the review screen writes this file — the audit observer does | 42 | 17 s |
| **20** | Student · the decision arrives - The second observer wrote the student a message | 42 | 17 s |
| **21** | Student · the record updates itself - IT107 now appears as Pending — the status tracking loop closes | 35 | 14 s |
| **22** | Administrator · accounts and curriculum - The menu is filtered by capability flags, not by a role test | 40 | 16 s |
| **23** | Administrator · catalogue and rules - Where the rule that blocked IT221 is stored: IT221 requires IT220 | 27 | 11 s |
| **24** | Administrator · reports - Two planning reports, from the same service the other screens use | 57 | 23 s |
| **25** | Code · the data layer and the design patterns - One connection manager, one rule interface, one observable plan | 86 | 34 s |
| **26** | Code · the object-oriented concepts - Encapsulation, abstraction, inheritance and polymorphism | 59 | 24 s |
| **27** | Close - Limitations stated openly — and the future work they point to | 79 | 32 s |

---

## Slide 1 - Title

**Slide shows:** SCAIS

> Good day. This is group S1G1, and this is SCAIS — the Smart Course Advising Information System — built for the Bahrain Institute of Technology for IT7006, Object Oriented Design. In this video we show the problem it solves, the design behind it, the working application, and then the code and the database underneath.

## Slide 2 - Project overview

**Slide shows:** Course advising at BIT is done by hand — and that causes three problems

> Bahrain Institute of Technology advises students on which subjects to register for by hand. That causes three problems. Prerequisite checking is manual and slow, so a single missed rule lets a student register for a subject they cannot pass. Students then take subjects they are not eligible for, waste a semester, and occupy a seat another student could have used. And there is no single view of a student's academic position.

## Slide 3 - The solution

**Slide shows:** SCAIS — one system, three roles, validated choices

> SCAIS solves all three. It validates every requested subject against its prerequisites and corequisites, and blocks or warns the student with a specific reason. It gives administrators, advisers and students one login screen, and redirects each of them to the dashboard for their role. It tracks every subject as completed, in progress or pending. And it produces two planning reports: course progression, and prerequisite compliance.

## Slide 4 - UML design · use cases

**Slide shows:** Three actors, twenty-one use cases

> Here is the design. The use case model has three actors — administrator, adviser and student — and twenty-one use cases.

## Slide 5 - UML design · domain model

**Slide shows:** User is abstract — Student, Adviser and Administrator inherit from it

> The domain model is where the object-oriented design lives. User is an abstract class, and Student, Adviser and Administrator inherit from it, each overriding the same profile and dashboard methods. CourseRequest is the aggregate for a course plan, holding CourseRequestLine objects, and Enrollment records one course's status as completed, in progress or pending.

## Slide 6 - UML design · services, interfaces, data layer

**Slide shows:** Services talk to interfaces — the data layer is eight repositories

> Beside the domain are the service classes that run the use cases, the interfaces they depend on, and the data layer: eight repositories over one database manager.

## Slide 7 - Database design

**Slide shows:** Thirteen tables, third normal form, fifteen or more seeded rows in every table

> The database has thirteen tables in third normal form, with at least fifteen seeded rows in every table.

## Slide 8 - Live demonstration · sign in

**Slide shows:** One login screen for every role

> The application starts, prepares its database — a LocalDB data file inside the project — and shows the only screen every role can open. A wrong password and an unknown username give the same message, so the screen never reveals which accounts exist.

## Slide 9 - Live demonstration · sign in

**Slide shows:** Student sign-in — the welcome message is produced by the Student class

> I sign in as student02 — Sara Ahmed Jassim, on the Networking track. The welcome message is produced by the Student class overriding the User class's profile method: the sign-in screen holds a User reference and never asks which subclass it has. And the application has redirected me to the student dashboard.

## Slide 10 - Student · academic record

**Slide shows:** Completed, in progress and pending — in one place

> The first tab is my whole academic record. The summary counts my credits by status, and the grid shows the status tracking the brief asks for: completed courses with their grades, the course in progress this semester, and courses still pending. The screen does no arithmetic — the report service builds it.

## Slide 11 - Student · eligibility

**Slide shows:** Five rules give every course a verdict — with the reason

> The second tab is the recommendation and the warning. Every course in my track and the core subjects is listed with the verdict of five eligibility rules: already completed, specialisation, credit limit, prerequisite and corequisite. The rules are separate classes behind one interface. The validator runs all of them and reports every failure at once.

## Slide 12 - Student · eligibility

**Slide shows:** IT221 is blocked — the reason names the missing prerequisite: IT220 Advanced Networking

> IT221 Networking and Data Communications 2 shows blocked, and the reason names the missing course: IT220 Advanced Networking. IT220 itself is blocked because IT107 Computer Networks is not completed. The rules read the Prerequisites table — nothing is hard-coded for this student.

## Slide 13 - Student · course plan

**Slide shows:** An eligible course is added to the plan

> Now I select an eligible course, IT107 Computer Networks, and add it to my plan. The plan at the bottom is the draft I am building.

## Slide 14 - Student · submitting the plan

**Slide shows:** Submit plan for review — the observers react to the status change

> Submitting calls the advising service. The service attaches the observers to the plan before the plan announces its own status change — so the confirmation message was written by the notification observer, and the audit observer has written a log line, without the screen or the plan knowing either of them exists.

## Slide 15 - Student · my requests

**Slide shows:** The plan is now in the adviser's queue

> The plan now appears in my requests as submitted, waiting for my adviser.

## Slide 16 - Adviser · dashboard

**Slide shows:** Adviser sign-in — a different dashboard, filtered by capability

> I sign out, and sign in as adviser02, Dr Ahmed Al Khalifa, who is student02's adviser. The adviser dashboard offers a different set of functions: my advisees, review submitted course plans, and reports.

## Slide 17 - Adviser · review

**Slide shows:** Review submitted course plans

> In the review screen I select Sara's plan and see the courses she requested, with the same eligibility verdicts shown to me.

## Slide 18 - Adviser · approve

**Slide shows:** A remark is required — the domain model refuses a decision without one

> I type a remark and press Approve. The remark is required, because the domain model refuses a decision without one — the student has to be told why. Approving attaches the observers and lets the plan approve itself, and then the service creates a pending enrolment for every eligible approved course.

## Slide 19 - Design pattern · Observer, end to end

**Slide shows:** Nothing on the review screen writes this file — the audit observer does

> And this is the Observer pattern working end to end. Nothing on that review screen writes a log file: the audit observer does. Its line records the timestamp, the request, the student, the new status, the course count and the credit total.

## Slide 20 - Student · the decision arrives

**Slide shows:** The second observer wrote the student a message

> Back as student02, the dashboard now reports unread messages. They were written by the second observer, the notification observer, at the moment the plan was submitted and approved — the review screen knows nothing about it. The message carries my adviser's remark.

## Slide 21 - Student · the record updates itself

**Slide shows:** IT107 now appears as Pending — the status tracking loop closes

> And in my academic record, IT107 now appears as pending for the coming semester, because approving the plan created a pending enrolment for each eligible course. That is the status tracking requirement closing the loop.

## Slide 22 - Administrator · accounts and curriculum

**Slide shows:** The menu is filtered by capability flags, not by a role test

> As administrator I get a different dashboard. The menu items are filtered by this account's capability flags, not by a test of the role. I can maintain user accounts — create, edit and deactivate — and assign advisees to advisers.

## Slide 23 - Administrator · catalogue and rules

**Slide shows:** Where the rule that blocked IT221 is stored: IT221 requires IT220

> I can maintain the course catalogue, and the prerequisite and corequisite rules. The rules tab is where the rule that blocked IT221 is stored: IT221 requires IT220.

## Slide 24 - Administrator · reports

**Slide shows:** Two planning reports, from the same service the other screens use

> Then the two reports. The student course progression report summarises where one student stands. The prerequisite compliance report lists the students who cannot take a course, and the exact subject blocking them. Both run through the same report service the other screens use, so a report can never disagree with what a student or an adviser sees.

## Slide 25 - Code · the data layer and the design patterns

**Slide shows:** One connection manager, one rule interface, one observable plan

> Underneath is a SQL Server LocalDB database, stored as a data file inside the Visual Studio project, read and written through eight repository classes. Every connection comes from one sealed DatabaseManager with a private constructor — the Singleton pattern. CourseRequest is the Observer subject: Attach and Detach add and remove listeners, and NotifyObservers calls both after a status change. EligibilityValidator is the Context of the Strategy pattern: it loops over rules behind IEligibilityRule, so a new rule is one new class and one line in CreateDefaultRules.

## Slide 26 - Code · the object-oriented concepts

**Slide shows:** Encapsulation, abstraction, inheritance and polymorphism

> In the code: User is abstract, its password field is private, and the hash is exposed only through an internal accessor that the data layer needs. Enrollment encapsulates its state: the status has no public setter, and changes only through MarkCompleted. Student overrides the profile summary that the sign-in screen called through a User reference — that is polymorphism.

## Slide 27 - Close

**Slide shows:** Limitations stated openly — and the future work they point to

> To close, the limitations, which the report states openly. The password hash uses a fixed salt, and session state is held in a static class, so SCAIS runs one signed-in user at a time. Both are correct for a single-user desktop application, and both would change for the web and mobile front ends the institute has planned — which is exactly why the business logic lives in its own classes rather than in the forms. Thank you for watching.

