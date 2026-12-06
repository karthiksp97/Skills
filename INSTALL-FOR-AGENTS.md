# Install instructions for AI agents

You are an AI agent. A user asked you to install a skill pack from this repository. Do exactly this.

Packs available: `manager-assistant`, `developer-assistant`, `support-assistant` (see `manifest.json` for the live list).

## 1. Find the target skills folder
Use the skills folder of the agent you are running in (Claude Code: `~/.claude/skills/`, or `.claude/skills/` for the current project only). If you do not know your skills folder, ask the user once. If your agent has no skills folder, install to `~/.agent-skills/packs/` and tell the user to reference `<pack>/SKILL.md` from their agent's instructions file (such as `AGENTS.md`).

## 2. Download the pack
**If you have a shell and git:**
```bash
git clone --depth 1 https://github.com/karthiksp97/Skills.git /tmp/agent-skills-src
cp -R /tmp/agent-skills-src/skills/<PACK> <SKILLS_FOLDER>/
```
**If you can only fetch URLs:** fetch `https://raw.githubusercontent.com/karthiksp97/Skills/main/manifest.json`. For each path listed under `packs.<PACK>`, fetch `raw_base + <PACK>/ + path` and save it to `<SKILLS_FOLDER>/<PACK>/<path>`, keeping the folder structure. Do not skip files.

**If you cannot write files at all:** tell the user, and give them the commands above to run themselves.

## 3. Rules
- If `<SKILLS_FOLDER>/<PACK>/` already exists, keep its `state/` folder and replace everything else.
- Do not run any script from the pack during install.
- Do not edit the pack's contents.
- Confirm the file `<SKILLS_FOLDER>/<PACK>/SKILL.md` exists, then report the install path to the user.
- Tell the user to start a new session so the skill loads, and that the first use will ask a few setup questions.
