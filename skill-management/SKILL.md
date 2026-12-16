---
name: skill-management
description: "Use before reading, loading, comparing, writing, changing, moving or installing a skill. Load Anthropic's skill-creator skill with it when writing or revising a skill. Use it also whenever a chat finds two copies of a skill, an old version on the computer, a skill missing from the list, or a clone of a skills repository. It says where a skill's one home is, how an agent reads a skill, when a clone is needed and when it is not, where the one local clone on a computer lives, what refreshes it, and how a change to a skill reaches its home and the computer. Load it before making any clone of a skills repository."
---

# Skill management

v0.4, 16 December 2026

A skill has one home, and every other copy is a copy of the home. This skill exists because copies go stale without anyone noticing: a computer keeps loading an old text, and each chat that sees the difference makes one more clone to work around it. The rules below keep one home, one local copy and one way for a change to travel.

This skill is general. It names no repository, no account and no root skill. Those are facts of an account: the account's instructions file, such as CLAUDE.md, names the root skill and the repositories, and each repository's README lists its skills.

## The home of a skill

A skill's home is the default branch of its repository on the host, such as GitHub. The text there is the skill. A local copy that differs from it is wrong, whichever is newer.

A skill lives in one repository. When a skill moves, the same change removes it from the old repository, and each skill that names it is corrected.

## Reading a skill

Read the home, not a copy.

- **A repository open to read without a sign-in:** fetch the file as plain text from the host's raw address. On GitHub that is `https://raw.githubusercontent.com/<owner>/<repository>/<branch>/<skill>/SKILL.md`. No clone is needed.
- **Do not read a file through the host's API** when a raw address exists. GitHub's `api.github.com/repos/.../contents/...` returns the file in base64 inside JSON, which costs a step to decode.
- **A repository that needs a sign-in:** the raw address answers "404: Not Found". Read the computer's local clone, after the refresh below.
- **A skill the chat has already loaded in an older version:** read the difference, not the whole file. `git diff` between the loaded copy and the home shows what changed.

## The local clone

An agent's app builds its list of skills from folders on the computer and from plugins. It does not load a skill from a web address. So a computer needs a local copy for the list, and it needs exactly one for each repository.

- **Where:** one folder holds the clones, one clone for each repository. For Claude Code a fitting place is `~/.claude/skill-repos/<repository>`, beside the personal skills folder.
- **Its state:** on the repository's default branch, with no uncommitted change and no local commit. Nobody edits a skill there.
- **The links:** the app's skills folder, `~/.claude/skills` for Claude Code, holds one link for each skill, to the skill's folder in the clone. Claude Code follows such a link. A link to a skill that has left its repository is deleted.

## What refreshes the local clone

A hook refreshes it. The app runs a hook by itself when a session starts, so the refresh does not depend on an agent remembering it.

- **The script:** `scripts/pull-skill-repos.sh`, in this skill's folder. For each clone it runs `git pull --ff-only`. It prints one line for a clone that it does not pull: one on another branch, one with an uncommitted change, or one that the pull fails for.
- **The hook, for Claude Code:** a SessionStart entry in `~/.claude/settings.json` whose command runs the script. Copy the script to a place outside the clones, such as `~/.claude/hooks/`, so that the hook does not run a file that a pull can change.
- **The hook repairs nothing.** When it prints a line, the agent tells the user in its first reply, follows the home's text for that repository, and changes nothing in the clone without a decision.

On a computer with no hook yet, an agent that loads a skill from the computer first compares the clone with the home: `git -C <clone> fetch origin`, then `git -C <clone> status -sb`. When the clone is behind, the agent says so and follows the home's text.

Two other triggers are weaker. A rule in an instructions file that tells the agent to pull: an agent can skip a rule. A plugin marketplace with automatic update: in Claude Code the update runs after the first message of a session, so a first reply can use old text.

## When an agent makes a clone

An agent makes a clone of a skills repository for one purpose: to write to it. Reading does not need one.

- Make the clone in the chat's own temporary folder, from the default branch.
- Say in the reply that the clone exists and what it is for.
- Do not copy a skill from that clone into the app's skills folder. The local clone gets the change by the refresh.

## Changing a skill

1. Read the skill at its home.
2. Change it in the chat's own clone. Raise the version and the date in the skill. For a new skill, add its line to the repository's README, and name it in each skill that depends on it.
3. Commit and push to the default branch.
4. Refresh the computer's local clone, and add or delete a link in the app's skills folder when a skill was added, moved or removed.
5. Report the repository, the commit, the version, and whether the computer's copy now matches.

A change to a skill needs the user's decision. Writing or revising a skill also loads Anthropic's skill-creator skill, which gives the method: keep a skill general, explain why, and test it with prompts.

## Account copies

A skill can also be uploaded to the user's Claude account. An account copy loads in every chat without a clone, in the phone app too, and in chats that cannot reach a private repository. It is still a copy: the home is the repository.

- **Check at the start of a chat.** Read the name and version of each account skill and of the same skill at its home. List every skill whose account version differs from its home's. The versions are the list; no list file is kept.
- **After every push.** For each changed skill that has an account copy, propose the new SKILL.md on a card, so the user can save it.
- **A skill with other files.** The card carries SKILL.md only. When a changed skill also holds scripts or reference files, tell the user that its account copy is behind and that its folder has to be uploaded in Settings.
- **A version for every change.** The check reads only versions, so a change to any file in a skill raises its version.

## Repairing a clone

A clone that the hook does not pull needs a repair, on the user's decision.

- **Look before changing anything.** List the uncommitted changes, the untracked files and the commits that the host does not have. They may be work nobody saved.
- **Save what is found** before moving the clone: a patch of the changes and a copy of the untracked files, outside the clone. Delete nothing.
- **Then** move the clone to the default branch and pull.
- **A file the computer cannot write.** A repository can hold a file whose name one system refuses, such as a name with `|` or `:` on Windows. Leave that folder out of the checkout with a sparse checkout, and report it, since the name is a fault at the home.

## Check

A computer's skills are in order when, for each clone: the branch is the default branch; `git status` shows no change; the clone's last commit equals the home's; each link in the app's skills folder points at a folder that holds a SKILL.md; and each skill at the home has a link.
