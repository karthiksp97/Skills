# Skills

A library of agent skill packs. Each pack is one folder that bundles everything for a role: an entry-point skill, sub-skills, reference documents and templates. Copy one folder and the whole pack works.

## Layout

```
skills/
├── manager-assistant/            <- one pack = one folder to copy
│   ├── SKILL.md                  entry point: routes to the right sub-skill
│   ├── skills/
│   │   ├── problem-solver/SKILL.md
│   │   ├── task-prioritizer/SKILL.md
│   │   └── ...
│   ├── state/                    fallback location for the saved profile
│   ├── references/               company SOPs, KPIs, escalation matrix, ...
│   ├── templates/                daily report, action plan, ...
│   └── scripts/                  helper scripts the skills can run
├── developer-assistant/
└── support-assistant/
template/pack/                    copy this to start a new pack
scripts/install.sh                search and install packs
scripts/build-index.sh            regenerates INDEX.md
INDEX.md                          full catalog (generated)
```

## Find a pack

- Browse [INDEX.md](INDEX.md)
- `./scripts/install.sh --list`
- `./scripts/install.sh --search escalation` (searches inside sub-skills too)

## Install with an AI agent (one prompt)

Paste this into any AI agent that can fetch URLs or run shell commands:

```
Install the manager-assistant skill pack by following the instructions at
https://raw.githubusercontent.com/karthiksp97/Skills/main/INSTALL-FOR-AGENTS.md
```

Replace `manager-assistant` with `developer-assistant` or `support-assistant` as needed. Agents without git can use `manifest.json`, which lists every file of every pack.

## Install by hand

```bash
git clone https://github.com/karthiksp97/Skills.git
cd Skills
./scripts/install.sh manager-assistant
```

Or by hand: copy `skills/manager-assistant/` into your agent's skills folder (for Claude Code, `~/.claude/skills/`).

Options: `--project` installs into the current project's `.claude/skills`; `--copy` copies instead of symlinking (symlinks update on `git pull`); `all` installs every pack.

## Add a pack

1. `cp -R template/pack skills/<role>-assistant`, then edit its `SKILL.md`.
2. Add one folder per sub-skill under `skills/<role>-assistant/skills/<name>/SKILL.md`, and list each in the entry-point table.
3. Put shared knowledge in `references/`, output formats in `templates/` and helper code in `scripts/`.
4. The pack folder name must match the `name` in its `SKILL.md` and be unique in the repo.
5. Run `./scripts/build-index.sh` and commit.

Everything is currently a placeholder marked `[PLACEHOLDER]`.

## First-run setup (state)

The first time a pack is used, it looks for the user's saved profile. If there is none, it runs its `onboarding` sub-skill: it asks for the preferred language, role, company, responsibilities and so on, then saves the answers. Later sessions load the profile instead of asking again. To redo setup, ask the assistant to update your profile.

The profile is stored outside any agent's config folder so that every agent can read and write it (some agents block writes inside their own config folder):

1. `$AGENT_SKILLS_STATE/manager-assistant/profile.md` if that environment variable is set
2. `~/.agent-skills/state/manager-assistant/profile.md` (default)
3. `state/profile.md` inside the pack (fallback; git-ignored)

Currently only `manager-assistant` has onboarding.

## Other agents

The packs are plain Markdown (`SKILL.md` files plus references, templates and scripts) and name no specific agent. Any agent that can read files can use them. Agents that load a skills folder (such as Claude Code) pick up the pack once it is copied there:

```bash
./scripts/install.sh manager-assistant --dir /path/to/that/agents/skills-folder
```

For agents without a skills folder, point the agent at `skills/manager-assistant/SKILL.md` (for example from its `AGENTS.md` or system prompt).
