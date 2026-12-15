---
name: "handoff-prompt"
description: "Writes the prompt that carries one chat's work to another chat or agent, such as a continuation of a chat, a task for a coding agent, or a note for another agent. Load prompt-writing with it, and coordination for a note to another chat or agent. Use whenever the user asks for a prompt, a handoff, or a continuation for a new chat or another agent, even when the word prompt does not appear."
---

# Handoff prompt

v0.9, 15 December 2026

This skill writes the prompt that an AI agent reads to pick up another chat's work. The reader is an AI agent, so the prompt is notes for that agent, not prose for a person.

This skill depends on the skill prompt-writing, in the same repository, which sets the standard for any prompt to an AI agent. Load it first. This skill adds only the form of a handoff prompt.

A note for another chat or agent goes through the skill coordination, in the same repository. Load that skill too when the prompt is such a note.

## What the prompt holds

The prompt holds these parts in this order, and it leaves out a part with nothing in it.

- The opening line: "Notes for the AI agent. Continuation of the <subject> chat of <dates>. Every number and commit here is a pointer to check against the current files."
- Push access, only when the open work changes a repository: "Push access to <repository> for each change the user approves in the chat," naming each such repository by owner and name. The line is the one approval a prompt carries.
- What is live: each release, commit, and tag, with the document that confirms them, named by its title and file ID.
- Decided: each motion that carried in the decide phase of ooda-loop, in one sentence. A recommendation for which no motion carried is not a decision, so the prompt either leaves it out or names it as open. Never write a decision as a person's, because words are not directives, as the skill words-are-not-directives says.
- Findings: what a test or a check showed, with its run and its numbers.
- Open: the next piece of work, stated as one task.
- The closing line: "Reply "Got it" and take up the open work from the record."

## Conventions

- The prompt names no repository to clone and no skill to load. The profile's startup step and the root skill working-with-a-product-developer already say what a chat loads at the start, and each skill's trigger in the root skill's index says when a chat pulls it. A list in the prompt makes the new chat load what its work does not need: on 13 December 2026 a prompt named four repositories, and the new chat cloned all four. The same chat attached two private repositories that the user's own message did not name, so the prompt is not needed to clear the session's permission check.
- The prompt spends few tokens, because every token in it sets the next chat spending tokens to read it and act on it. Each sentence tells the reader something it cannot find more cheaply on its own, and the prompt points to a file, a doc, or a commit rather than copying its content.
- The prompt carries no rules, because the rules live in working-with-a-product-developer, which every chat reads. A task is not a rule: "Trace how those numbers reached the scoring" is a task.
- Every number in the prompt is a pointer. A release, a commit, a count, or a score tells the reader where to look, and the reader checks it against the current files before using it.
- The prompt names each item in plain words, such as the seat checklist or the bycatch night, and not by a task or build code alone.
- The prompt names each document by its title and its place: the project doc's path, the Google Doc's file ID, or the repository and path.
- Each sentence is a plain declarative sentence with one claim.
- The prompt holds no finished work. A finished item comes off the list and leaves no pointer to where it was built, because the next chat finds that work in the repository and its release documents.

## Delivering it

The prompt goes in one block in the reply, so that the user can copy it from a phone.

The prompt keeps no other record. The chat writes no project doc, status section, or log line for the prompt or for the finished work. The documents that already hold such facts, such as the deploy coordination doc and a repository's release documents, stay as they are.

## Example

A prompt that carries a web product's chat to a new one. Its open item asks for a check rather than stating a cause as fact, because the cause has not been checked:

> Notes for the AI agent. Continuation of the web product chat of March 3 to 4. Every number and commit here is a pointer to check against the current files.
>
> Live, per the deploy coordination doc in the product repository at docs/deploys.md: web release 20260304-0900, worker release worker-20260304-0930. Product main 3f2a91c.
>
> Decided: the export page adds a date filter, and an empty filter exports every row.
>
> Findings: the March 4 test export held 1,212 rows; the database query for the same dates returned 1,240.
>
> Open: find where the 28 missing rows drop out. Check the export job's log before calling it a bug in the filter.
>
> Reply "Got it" and take up the open work from the record.
