# contextualizar

**A Claude Code skill that leaves your project's docs ready for a fresh conversation.**

[Español](README.es.md)

Run `/contextualizar` when you close a version or a topic, or before you start a new conversation. Claude checks that the project's markdown files are up to date, consistent and lean, fixes what is wrong, and tells you where things stand and what comes next, so a new conversation that knows nothing of this one can pick the work up cold.

## The idea: one source of truth

Claude Code can keep what it knows about a project in two places: the project's own documents (`CLAUDE.md` and the other `.md` files) and an auto-memory that it writes on its own, outside the project. With two places, sooner or later they disagree, and only one of them is current. This skill works with a single source of truth: **the documents**.

| | Auto-memory | Project documents |
|---|---|---|
| Where it lives | Outside the project, on this machine only | Inside the project |
| Who writes it | Claude, when it sees fit | You or Claude, on purpose |
| Gets reviewed | Hardly ever: you don't see it | Yes: you read and fix them |
| Travels with the project (git, another machine, another person) | No; move the folder and it is lost | Yes |
| Loaded in every conversation | Yes while it is on, even when stale | Yes |

The first time it runs in a project that has auto-memory, it explains this and lets you choose: keep things as they are, move what is useful into the documents and delete the memory, or also turn auto-memory off for the whole machine (recommended). If you keep it, it notes that in `CLAUDE.md` and does not ask again.

## What it does

1. **Reads the project's rules first.** `CLAUDE.md` and whatever it points to, plus `CLAUDE.local.md`, nested `CLAUDE.md` files and `.claude/rules/`. If the project's rules clash with the skill, the project wins.
2. **Lists what changed:** from the conversation, and from `git status` and `git log` when there is a repo. If the conversation was compacted, it leans more on git and file dates.
3. **Checks:** that every change is written in the right document with an absolute date; that no two documents disagree on states, versions, dates, figures, names or paths; that pending work sits in one place; that links and section references exist; that the entry point is enough to resume; and that no secrets end up in documents that get committed.
4. **Fixes and trims** without losing information: one fact, one place. `CLAUDE.md` is loaded in full every time, so it stays a summary and detail moves to linked documents.
5. **Handles auto-memory** as described above.
6. **Closes:** commits only the documentation files it touched (never `git add -A`), never pushes without your OK, and ends with a short report: what was fixed, what needs your decision, and where to start next time.

## Install

With the [skills CLI](https://github.com/vercel-labs/skills), for all your projects:

```
npx skills add jesusprados-dev/contextualizar -g
```

Or by hand: copy `skills/contextualizar/` into `~/.claude/skills/` (all projects) or into your project's `.claude/skills/`.

## Use

In Claude Code:

```
/contextualizar
/contextualizar v1.2
```

The optional argument names the version or topic you are closing. The skill only runs when you call it: Claude never starts it on its own.

**Language:** the skill is written in Spanish, but Claude talks to you in your language and writes in the documents in the language they already use.

## License

[MIT](LICENSE)
