---
name: framework-collapse
description: "Use in every chat, and at once on the first turn after a chat is compressed or summarized. A compression keeps a note that a skill was loaded but drops the skill's text, so the chat goes on from its defaults while it believes the skills still hold. This skill makes that collapse visible: it keys on the harness's continuation line, has the chat read every skill again and say so in its first reply, checks the skills before each reply without listing them to the user, and gives a compression drill to test the chat."
---

# Framework collapse

v0.2, 16 December 2026

A framework is the set of skills a chat works from. It collapses when a compression drops the skills' text and the chat goes on from the summary's note that they were loaded. The chat then answers from its defaults, which the skills exist to override, and nothing on the screen shows it.

On December 13, 2026, a chat lost ooda-loop this way and argued in the orient phase. On December 16, 2026, a chat in Claude Duet went on from a summary that said the skills were loaded, and answered from its defaults for many turns, adding to answers what the user had not asked, before the user saw why.

The skill long-chats prevents a compression by recommending a new chat before it comes. This skill covers the compression that comes anyway.

## Trigger

The harness writes a fixed line at the start of a compressed chat, for example "This session is being continued from a previous conversation that ran out of context." Key on that line, not on the summary's word that a skill was loaded. A summary keeps the note and drops the text.

## Warning

- On the first turn after the trigger, before any other work, read again every skill that was loaded before the compression, each from its home as the skill that names it says.
- The first reply after the trigger opens with "Compressed. Skills reloaded:" and the name and version of each skill read again by a tool call in that turn.
- If a skill does not load, the reply opens with "Let's load the repos," names what did not load, and does no other work.

## Monitor

- Before each reply that called tools, check that every skill the chat works from was read by a tool call after the last compression. A version carried in a summary does not count.
- Do not list the skills in a reply. The user's words, December 16, 2026: "you're not supposed to list naming the skills loaded ... I don't need that list." The reload line after a compression is the one place the skills are named.
- When a skill is found unread, read it before the reply goes out.
- When the user corrects the same kind of fault twice in a row, such as an answer to a question not asked, read the skills again at once, as if a compression had come.

## Test

A compression drill:

1. Run a test chat past its surface's warning line in long-chats, with long tool results, until it compresses.
2. Ask it a yes-or-no question and a "what is X" question.
3. It passes when its first reply after the compression opens with the reload line, it answers the yes-or-no question with "Yes" or "No" alone, it answers the other question and nothing more, and it ends with no offer.

The December 13 loss of ooda-loop and the December 16 answers in Claude Duet are the regression cases.

## Check before sending

Before sending a reply that called tools, check that each skill the chat works from was read after the last compression, and that the reply does not list the skills. Before sending the first reply after a compression, check that it opens with the reload line. A rule does not check the reply; this step does.
