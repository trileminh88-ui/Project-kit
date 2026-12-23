# Requirement quality

Reference for `prd-writer`.

## A requirement

Form: `<Actor or system> <can / must / must not> <observable behavior> [<condition>].` At most 30 words, active voice.

| Test | Question |
|---|---|
| One thing | Can it be accepted or rejected as a whole? If "and" joins two behaviors, split it |
| Observable | Could a tester see whether it is met without asking the author? |
| Needed | Which goal, gap, rule or constraint disappears without it? |
| Sourced | Who or what says so, and where? |
| Free of solution | Would it still be true with a different screen or technology? |
| Consistent | Does it agree with the other requirements, the permissions and the states? |
| Right level | Would the business sponsor understand it? Details go to the story |

| Instead of | Write | Or, when the sources do not say |
|---|---|---|
| "The system should be fast" | "The search result appears within 2 seconds for 95% of requests", if someone agreed the number | `Open`: which response time is accepted, measured where? |
| "Users can manage bookings" | One requirement each for create, change, cancel, view | `Open`: which of these, for which role? |
| "Admin approves if necessary" | "A branch manager must approve a booking outside opening hours" | `Open`: when is it necessary, and who is "admin"? |
| "A blue button saves the booking" | "The patient can save the booking" | - |
| "Support all common devices" | The list of platforms from the source | `Open`: which ones? |

Words that need a question: all, any, etc., usually, if possible, as needed, appropriate, simple, flexible, real time, similar to.

## What must not be missing

Go through these for each actor and each state. What applies but is not answered is an open question, not a requirement that Claude fills in.

- The way in, and what must be true before
- Who may, who may not, on whose data
- Undo, change, cancel, expire
- What happens when two people act at the same time
- What others must learn: notifications and handovers
- Money, legal effect or anything that cannot be undone
- What happens when another system does not answer
- What must be recorded, and who may see it
- Existing data and existing users on the first day
- What stops existing

## A goal

`<What changes for the business>, measured by <measure>, from <today> to <target> by <date>.`

Example: "Fewer double bookings, measured by bookings with the same doctor and time per week, from 5 to 0 within one month after go-live." Each number needs a source. Without one: name the measure, leave today's value and target `Open`, and ask who can supply them.

A feature is not a goal ("launch the booking page"), and neither is a wish without a measure ("better service").

## Priority

- `Must`: without it the release has no value, breaks a contract, a law or a safety rule. Name which.
- `Should`: important, there is a workaround. Name it.
- `Could`: useful, first to be dropped.

When everything is `Must`, ask the PO: "If the date is fixed, which of these would you drop first?"

## A breakdown

Good: "Patient books an appointment", "Patient cancels an appointment", "Receptionist sees the day's schedule of all branches". Each has an actor, a trigger, an outcome and can be accepted alone.

Not a child: "Booking screen", "Booking API", "Database for appointments", "Error message when the slot is taken", "Frontend for cancellation".

Split when: different actors with different goals, different releases, one part can be accepted without the other, or one part waits for a third party.
Combine when: one is useless without the other, or they share every rule and are accepted together.
