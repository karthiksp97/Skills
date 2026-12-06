---
name: manager-assistant
description: [PLACEHOLDER] Everyday support for managers. Routes to the right sub-skill in skills/. Use for any Manager Assistant task.
---

# Manager Assistant

Entry point for the Manager Assistant pack. Pick the sub-skill that fits the request, read its `SKILL.md`, and follow it.

## Step 0: load the user's profile (always do this first)

**Profile location** (first one that exists or can be written):
1. `$AGENT_SKILLS_STATE/manager-assistant/profile.md`, if the environment variable `AGENT_SKILLS_STATE` is set.
2. `~/.agent-skills/state/manager-assistant/profile.md` (default; outside any agent's config folder, so every agent can read and write it).
3. `state/profile.md` inside this pack's folder (fallback, only if the agent can write there).
4. If none can be written, show the finished profile to the user and ask them to save it to location 2 themselves.

**Steps**
1. Look for `profile.md` in the locations above.
2. **Missing, or `setup_complete` is not `true`:** read `skills/onboarding/SKILL.md` and run it before anything else. Then continue with the user's original request.
3. **Present:** read it, reply in `preferred_language`, and use the role, responsibilities, KPIs and decision limits to tailor every answer. Do not ask questions the profile already answers.
4. If the user says their situation changed, or asks to redo setup, run onboarding again and update only what changed.

## Sub-skills

| Sub-skill | Read when |
|---|---|
| `skills/onboarding/SKILL.md` | First run, or the user wants to update their setup |
| `skills/problem-solver/SKILL.md` | TODO: when to pick problem-solver |
| `skills/executive-communicator/SKILL.md` | TODO: when to pick executive-communicator |
| `skills/task-prioritizer/SKILL.md` | TODO: when to pick task-prioritizer |
| `skills/execution-planner/SKILL.md` | TODO: when to pick execution-planner |
| `skills/focus-manager/SKILL.md` | TODO: when to pick focus-manager |
| `skills/decision-advisor/SKILL.md` | TODO: when to pick decision-advisor |
| `skills/performance-analyst/SKILL.md` | TODO: when to pick performance-analyst |
| `skills/managerial-coach/SKILL.md` | TODO: when to pick managerial-coach |

## Shared files
- `references/` company knowledge the sub-skills rely on (SOPs, KPIs, escalation rules)
- `templates/` reusable output formats (reports, plans, updates)
- `state/` fallback location for the saved profile (see Step 0). Personal data: never overwrite it without asking.
- `scripts/` helper scripts the sub-skills can run

## Rules
- TODO: tone, limits and anything every sub-skill must follow
