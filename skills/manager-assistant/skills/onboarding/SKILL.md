---
name: onboarding
description: First-run setup for the manager-assistant pack. Asks the user nine configuration questions and saves the answers to the profile file. Use when the profile file is missing or the user asks to redo or update their setup.
---

# Onboarding

Runs once after install, and again whenever the user asks to update their setup.

## Steps
1. Greet the user briefly and explain that a short setup (9 questions) will personalise every answer. They can skip any question.
2. Ask the questions below. Ask question 9 (language) **first**, so the rest of the conversation is in the user's preferred language. Then ask the others in groups of two or three, not all at once.
3. Write the answers to the profile location defined in Step 0 of the pack's `SKILL.md` (default `~/.agent-skills/state/manager-assistant/profile.md`), using `templates/profile.md` as the format. Create the folder if needed. If the write fails, do not retry by other means: show the profile and ask the user to save it there. Keep the user's own wording; do not invent answers. Mark skipped questions as `not provided`.
4. Show the user a short summary and ask them to confirm or correct it.
5. Set `setup_complete: true` in the file's header once confirmed.

## Questions
1. What is your job role and designation?
2. What does your company do?
3. What are your main responsibilities?
4. Who do you report to, and what do they expect from you?
5. What types of tasks do you handle daily?
6. What problems or difficulties do you face at work?
7. How is your performance measured?
8. What decisions can you make independently, and what requires approval?
9. Which language do you prefer for communication and explanations?

## Updating
If the user changes one answer later, edit only that section of the profile file and leave the rest unchanged.

## Privacy
The profile holds personal and company details. Never copy its contents into references, templates or anything else.
