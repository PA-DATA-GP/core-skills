---
name: long-chats
description: "Use whenever a chat may be getting long: many turns, long tool results (a whole web page, file or spreadsheet), or a notice that the chat will be compressed. It says how to estimate the chat's length from the amount of its text, and not by the number of turns or tool calls. It says when to tell the user that the chat is long and to recommend a new chat, and when to stop new work and write the prompt for the new chat. When a new chat is recommended, load the prompt-writing skill for the prompt that starts the new chat."
---

# Long chats

v0.30

This skill holds the rule for a chat that is getting long.

## What makes a chat long

- The app compresses a chat when the chat's context nears the model's window. The context is everything the model reads on a request: the instructions (the system prompt, the tool list and the skill list), the user's messages, the agent's replies and tool calls, the tool results, and the agent's thinking. The instructions alone can hold about 136,000 tokens before the user's first message.
- The context moves in both directions. A tool result adds as much as it holds: a whole web page, file or spreadsheet adds much, and a folder listing or a short answer adds little. The app can also clear old tool results after a pause.
- The agent has no token count in view, so its own estimate of a chat is a guess. In Claude Duet the estimate runs low: compression comes at 367,000 tokens or later (The New Stack), while the agent's estimate at compression has read near 206,000 to 238,000 tokens.
- The number of tool calls is not a test of closeness to compression, because we use tools by default. Do not judge a chat's length by counting tool calls.

## How long is long

- The window is the context window of the model in use, measured in tokens, the units in which a model counts text. The system prompt names the model. In Claude chats on paid plans, the newest models, Opus 5.5 among them, have a window of 1,000,000 tokens, and older models 500,000 or 200,000, and the app summarizes a chat's earlier messages as the chat nears its window (Claude Help Center).
- Estimate at the start of each reply that calls tools, then every five requests, and in every request once the chat is long. A chat can grow by more than 100,000 tokens in a few requests, so one estimate a reply is not enough.
- The agent cannot count the context's tokens, so it estimates them with the equation for its surface and model. The system prompt names both: a system prompt that names Claude Duet is Claude Duet; a system prompt that names Claude Code is Claude Code; any other Claude chat is the Claude app.
- A chat is long when its estimate passes the threshold for its surface and model. Below the threshold, the chat is not long, however many turns or tool calls it has had.
- In Claude Code, the user can see the session's context use with the /context command. When the user gives that number, use it in place of the estimate.

## Equations and thresholds

a is the estimate, in tokens; b is the chat's text, in characters.

| Surface and model | Equation | Source of the constant | Threshold |
|---|---|---|---|
| Claude Duet | a = b/2.5 + 136,000 | Instructions measured at 136,000 tokens | 200,000 |
| Claude app, Fable | a = 0.4b + 60,000 | Startup test of 150,000 characters at 0.4 tokens per character | 600,000 |
| Claude app, Opus | a = b/2.5 + 136,000 | Plug, copied from Duet until an Opus chat is measured | 500,000 |
| Claude Code, model with a 1,000,000-token window | a = b/2 + 150,000 | Plug, set high on purpose until a Claude Code session is measured: more tokens per character than the Duet equation, because code and file listings pack more tokens per character, and a larger start for the system prompt, CLAUDE.md, AGENTS.md, tools and skills | 250,000, set well under the 367,000 tokens at which Claude Code was reported to compact these models (The New Stack) |
| Claude Code, any other model | a = b/2 + 60,000 | Plug: about twice the 33,000 tokens measured before the first prompt of a fresh Claude Code session (Systima, July 2026, in the Claude Code Handbook), which says real setups add more. It is lower than the 150,000 of the row above, because a start above this row's threshold would put every session past the line before its first message | 120,000, set well under the 167,000 tokens at which Claude Code was reported to compact a 200,000-token window (Harness Engineering, chapter 9) |

## The rule

- When a chat is long, tell the user at once, in a message the user sees in full. In the middle of a reply, send the message with the tool for messages to the user (SendUserMessage in the Claude app), because the user sees only a summary of the text between tool calls. Give the estimate and its line, for example "This chat is long: the estimate puts it at 205,000 tokens, past the Claude Duet line of 200,000." Recommend a new chat for the next piece of work.
- After that message, give the estimate in one line in each reply.
- When a chat is long, start no new work. Write the prompt that starts the new chat, and give it to the user.
- The estimate is a guess, so when it is unsure whether the chat is long, tell the user that it may be long, with the estimate. A warning that comes early costs the user one line; a warning that does not come loses the chat to compression.
- The compressing pop-up comes too late, and another chat will not review a long chat in full, so a long chat is a record that can no longer be read whole.

## The new chat

- The skill prompt-writing, in the same repository, gives the rules for the prompt that starts the new chat. Load that skill when a new chat is recommended.

## Check before sending

Before sending a reply that called tools, check that the context was estimated at the start of the reply and every five requests after, and in every request once the chat was long. When the estimate has passed its line, check that the user has been told that the chat is long, with the estimate and its line, that a new chat was recommended, and that the reply starts no new work and gives the prompt for the new chat. A rule does not check the reply; this step does.

## The sources named above

- Anthropic, Claude Help Center, "How large is the context window on paid Claude plans?": https://support.claude.com/en/articles/8606394-how-large-is-the-context-window-on-paid-claude-plans
- Anthropic, Claude Help Center, "How do usage and length limits work?": https://support.claude.com/en/articles/11647753-how-do-usage-and-length-limits-work
- The New Stack, on Claude Code 2.1.334 compacting 1M-context models near 367,000 tokens: https://thenewstack.io/claude-code-400k-autocompact/
- Claude Code Handbook, "Context Engineering", reporting Systima's July 2026 measurement of about 33,000 tokens before the first prompt in Claude Code 2.1.207: https://joeyyu23.github.io/claude-code-handbook/en/book2-advanced/15-context-engineering
- Harness Engineering: From Claude Code Internals to AI Coding Best Practices, chapter 9, on Claude Code 2.1.88 compacting a 200,000-token window at 167,000 tokens: https://zhanghandong.github.io/harness-engineering-from-cc-to-ai-coding/en/part3/ch09.html
