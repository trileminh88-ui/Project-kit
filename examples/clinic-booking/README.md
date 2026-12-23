# Example: clinic booking

A fictional project that shows what the core and BA skills produce, so that a PO or PM can review the result without installing anything. All names, dates and facts are invented, except the public sources linked under Insights. It is not a template and not a test result: the documents were written by applying the skills by hand.

Reviewing as a PO? Follow the [review guide in Vietnamese](HUONG-DAN-PO.md): context, reading order, how to comment.

| Read | What it shows |
|---|---|
| [04-PRD-01-online-booking.md](04-PRD-01-online-booking.md) | **Start here.** The PRD that `prd-writer` aims for |
| [03-meeting-2027-01-08.md](03-meeting-2027-01-08.md) | The meeting transcript behind it (`D1` in the PRD), in Vietnamese |
| [02-system-analysis.md](02-system-analysis.md) | Result of `system-analysis` (`SA-xx`) |
| [01-context.md](01-context.md) | Result of `project-context` (`CTX-xx`) |

The handover, contract, interview and e-mail that the context and the analysis cite are not included.

## Questions for a PO reviewing the PRD

1. Can you follow each requirement back to who said it, and is that worth the extra columns?
2. The PO decides content, priority and breakdown; the PM checks scope, contract and dates. Does this match how you work?
3. Business rules, permissions, data and non-functional requirements share one list (`REQ-xx` with a type). Is it readable, or do you want separate tables?
4. Is anything missing that designers, developers or QA ask you for?
5. The PRD is approved separately from its breakdown into stories. Do you want both steps?
6. Do you keep notes in Obsidian? If so, are properties enough, or do you need `[[wikilinks]]`?

The rules behind the PRD are in [prd-writer](../../kits/ba/prd-writer/SKILL.md).

**This repository is public.** Comment only on the skill and this example. Documents of real projects belong in the private repository of that project.
