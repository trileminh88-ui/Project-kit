# Checklists

Reference for `system-analysis`. Questions to test the evidence against. They show where to look; they are not requirements and not a list to copy into the documents. Skip what the scope does not touch.

## As-is

- Who starts the process, and what triggers it? When is it finished, and who knows that?
- Who does each step, in which tool, with what information?
- What happens in the exceptions: cancellation, correction, no answer, absence, end of month, system down?
- Which steps happen outside the system: phone, paper, chat, private spreadsheets?
- Which rules do people follow that no document states?
- Do all branches, teams or shifts work the same way?
- Which problems are named, by whom, with what effect? Is there a number behind them, and where does it come from?
- Who else depends on the result?

## Gaps

- Does every in-scope item have a row, also the ones that only change a little?
- Does every deliverable other than software (training, migration, documentation) have a row?
- Which current functions, reports or workarounds disappear with the change, and does their user know?
- Does the change affect the work of people who are not in CTX-03?
- Is there a period in which old and new run side by side?
- Which gaps depend on the client, a third party or a decision?
- Is a gap really in scope? If CTX-02 does not cover it, it is a change request candidate.

## Permissions

- Which roles exist in reality, not only in the system? Do people share accounts?
- For each action: view, create, change, cancel or delete, approve, export, configure. Who may do it, on whose data?
- Is access limited by branch, team, customer or own records?
- Are there actions one person must not do alone (create and approve, for example)?
- Who gives and removes a role? What happens when someone changes job or leaves?
- Is there temporary or substitute access? Access for support staff or suppliers?
- Which actions must be recorded (who, when, what), for how long, and who may read that record?
- What may a person do without signing in?
- What do system accounts do, and who is responsible for them?

## Data

- What does each entity mean to the business? Is the same word used for different things?
- Which system is right when two disagree?
- Who owns the data, who may correct it?
- Which data is personal, health, financial or otherwise protected? Which rule applies, and who confirmed that?
- Where may it be stored and processed? How long must it be kept, and when must it be deleted?
- How much is there today, and how much is added per day? From which source is that number?
- Quality: duplicates, missing values, free text, different formats, outdated records.
- Migration: what moves, how far back, who cleans it, how is it checked, who accepts it, what happens to changes during the cut-over, what happens to the old data?
- Reports: who uses them, for which decision, and what breaks without them?

## Integrations

- What is the business purpose, and what happens in the business when it does not work?
- Who owns the other system, and is that person ready to support the project? From when?
- Which system starts the exchange? How often, how fast must it be?
- Which data goes in which direction? Which system is the source of truth for each field?
- Which interface exists today: API, file, database, manual entry? Is there a current document and a version?
- How is access granted, by whom, and how long does it take?
- Limits: volume, rate, opening hours, maintenance windows.
- Failure: retry, duplicate messages, partial data, who notices and who acts?
- Is there a test environment with usable, non-real data?
- Will the other system change during the project?
- Does the contract say who pays for or builds the other side?

## Reading evidence

| Source | Watch for |
|---|---|
| Manual, specification | Date and version. Describes the plan, not always the result |
| API document | Compare with a real response in a test environment before calling it `Observed` |
| Spreadsheet | Hidden sheets and columns, formulas, colors with a meaning, several copies |
| Interview | One person's view. Ask a second role for the same process |
| Code, database schema | Shows what the system can do, not what people use or what is right |
| Screens | Shows one role's view. Note which role was signed in |
| Tickets, support log | Real problems, but not how common they are |
