---
name: long-chats
description: "Use whenever a chat may be getting long: many turns, long tool results (a whole web page, file or spreadsheet), or a notice that the chat will be compressed. It says how to estimate the chat's length from the amount of its text, and not by the number of turns or tool calls. It says when to tell the user that the chat is long and to recommend a new chat, and when to stop new work and write the prompt for the new chat. When a new chat is recommended, load the prompt-writing skill for the prompt that starts the new chat."
---

# Long chats

v0.24, 16 December 2026

This skill holds the rule for a chat that is getting long.

## What makes a chat long

- The app compresses a chat when the chat's context nears the model's window. The context is everything the model reads on a request: the instructions (the system prompt, the tool list and the skill list), the user's messages, the agent's replies and tool calls, the tool results, and the agent's thinking. In a chat of 28 November 2026, the instructions alone held about 136,000 tokens before the user's first message.
- The context moves in both directions. A tool result adds as much as it holds: a whole web page, file or spreadsheet adds much, and a folder listing or a short answer adds little. The app can also clear old tool results: on 28 November 2026 a chat fell from 470,938 tokens to 367,071 after a pause of three hours.
- The agent has no token count in view, so its own estimate of a chat is a guess. On 28 November 2026 the agent's estimate of a chat's text, without the instructions, stood near 300,000 tokens when the app compressed that chat.
- On 13 December 2026, in Claude Duet, the app compressed a chat while the agent's estimate stood at 238,000 tokens. Compression comes at 367,000 tokens or later (The New Stack, 4 December 2026), so the estimate left out at least 129,000 tokens, close to the 136,000 tokens the instructions held on 28 November 2026.
- The number of tool calls is not a test of closeness to compression, because we use tools by default. Do not judge a chat's length by counting tool calls.

## How long is long

- The window is the context window of the model in use, measured in tokens, the units in which a model counts text. The system prompt names the model. In Claude chats on paid plans, the newest models, Opus 5.5 among them, have a window of 1,000,000 tokens, and older models 500,000 or 200,000, and the app summarizes a chat's earlier messages as the chat nears its window (Claude Help Center).
- Estimate at the start of each reply that calls tools, then every five requests, and in every request once the chat is long. On 28 November 2026 a chat grew by about 141,000 tokens in five requests and by at least 248,000 tokens in one reply, so one estimate a reply is not enough.
- A chat is long when its context passes 300,000 tokens. In one practitioner's sessions on Opus 5 and Opus 5.5, the share of cases in which one of five rules broke rose from 21 percent just below 300,000 tokens of context to 39 percent above it, while three rules showed no clear change (Moraru, 4 October 2026). Below the line, the chat is not long, however many turns or tool calls it has had.
- The agent cannot count the context's tokens, so it estimates them with the equation for its surface. In both equations, a is the estimate, in tokens, and b is the chat's text, in characters.
  - **Claude Duet:** a = (1/2.5)b + 136,000. The 136,000 tokens are for the instructions and the other context the agent does not count.
  - **Claude app, Fable:** a = 0.4b + 60,000. The 60,000 tokens are the 150,000 characters of the startup test of 14 December 2026, at 0.4 tokens per character.
  - **Claude app, Opus:** a = (1/2.5)b + 136,000, a plug equation until an Opus chat is measured.
- The estimate is no measurement: a chat is long when a passes the warning line for its surface, below.

## By surface

The system prompt names the surface. A system prompt that names Claude Duet is Claude Duet; any other Claude chat is the Claude app.

- **Claude app:** the app summarizes a chat as the chat nears the model's window (Claude Help Center). A chat of 28 November 2026 held 470,938 tokens without compression. There are two warning lines: Fable, 600,000 tokens; Opus, 300,000 tokens, until an Opus chat is measured. At the line, the agent tells the user to change chats.
- **Claude Duet:** Claude Duet runs on the Claude Code harness, which compacts a 1M-context model near 367,000 tokens since version 2.1.334 (The New Stack, 4 December 2026). The warning line is 200,000 tokens. On 13 December 2026 one chat compacted when the estimate read 228,000 tokens and another when it read 209,000 tokens; on 16 December 2026 one compacted when the estimate read about 206,000 tokens. The estimate runs low against the harness count, so the line sits below the lowest point.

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
- The New Stack, on Claude Code 2.1.334 compacting 1M-context models near 367,000 tokens, 4 December 2026: https://thenewstack.io/claude-code-400k-autocompact/
- Gabriel Moraru, "Opus 5 and the 1M Promise: does Claude stay good over its whole context window?", his blog, 4 October 2026, on his own tests of Opus 5 and Opus 5.5. Read in a search excerpt on 11 December 2026. https://gabrielmoraru.com/opus-5-1m-context-window/
