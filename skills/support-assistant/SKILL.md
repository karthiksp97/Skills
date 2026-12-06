---
name: support-assistant
description: [PLACEHOLDER] Everyday support for customer-support agents. Routes to the right sub-skill in skills/. Use for any Support Assistant task.
---

# Support Assistant

Entry point for the Support Assistant pack. Pick the sub-skill that fits the request, read its `SKILL.md`, and follow it.

## Sub-skills

| Sub-skill | Read when |
|---|---|
| `skills/ticket-triager/SKILL.md` | TODO: when to pick ticket-triager |
| `skills/reply-drafter/SKILL.md` | TODO: when to pick reply-drafter |
| `skills/escalation-handler/SKILL.md` | TODO: when to pick escalation-handler |
| `skills/knowledge-base-writer/SKILL.md` | TODO: when to pick knowledge-base-writer |

## Shared files
- `references/` company knowledge the sub-skills rely on (SOPs, KPIs, escalation rules)
- `templates/` reusable output formats (reports, plans, updates)
- `scripts/` helper scripts the sub-skills can run

## Rules
- TODO: tone, limits and anything every sub-skill must follow
