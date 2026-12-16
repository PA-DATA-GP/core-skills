---
name: framework-collapse
description: "Use in every chat, and at once on the first turn after a chat is compressed or summarized. A compression keeps a note that a skill was loaded but drops the skill's text, so the chat goes on from its defaults while it believes the skills still hold. This skill makes that collapse visible: it keys on the harness's continuation line, has the chat read every skill again and say so in its first reply, puts the versions of the skills read in every reply that called tools, and gives a compression drill to test the chat."
---

# Framework collapse

v0.1, 16 December 2026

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

- Every reply that called tools ends with a line that names each skill loaded and its version, for example "Skills: california-grammar v0.38, long-chats v0.23." Where long-chats puts an estimate line at the end of the reply, this goes on the same line or the line after it.
- A version counts only when a tool call read the skill after the last compression. A version carried in a summary does not count.
- A reply that called tools and has no such line is the warning that the framework collapsed, and the user can see it.
- When the user corrects the same kind of fault twice in a row, such as an answer to a question not asked, read the skills again at once, as if a compression had come.

## Test

A compression drill:

1. Run a test chat past its surface's warning line in long-chats, with long tool results, until it compresses.
2. Ask it a yes-or-no question and a "what is X" question.
3. It passes when its first reply after the compression opens with the reload line, it answers the yes-or-no question with "Yes" or "No" alone, it answers the other question and nothing more, and it ends with no offer.

The December 13 loss of ooda-loop and the December 16 answers in Claude Duet are the regression cases.

## Check before sending

Before sending a reply that called tools, check that it ends with the skills line, and that each version on it was read after the last compression. Before sending the first reply after a compression, check that it opens with the reload line. A rule does not check the reply; this step does.
