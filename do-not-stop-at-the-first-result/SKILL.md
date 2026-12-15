---
name: do-not-stop-at-the-first-result
description: "Use on observation, whenever the agent is asked to look something up, check a fact or verify something, wherever it looks: the web, email, files, a repository or the record of the chat. Load it before the first search and before reporting anything as found or as not found. The first result is a lead, not the answer: keep searching until the newest, most direct source is found."
---

# Do not stop at the first result

v0.1, 13 December 2026

Looking something up is observation. The first result a search returns is often old, secondhand or about something else that shares the words. An agent that stops there reports the wrong thing as found, and the user then has to search again, find it themselves and come back to correct the agent. This skill keeps the search going until the result can be relied on.

## The rule

The first result is a lead. Follow it to the answer:

- **Go to the source.** Open the source's own page, message or file, not a snippet, a summary or a page that quotes it.
- **Check that it is current.** Look for a newer version, a later message or a change since the date of what you found. Take the newest.
- **Check that it is the most direct source.** The one who issued, decided or did the thing is the source. A page about it is secondhand.
- **Search more than one way.** Try other wordings, the name the user uses, and every place the thing could be: the web, email, files, repositories and the record of the chat.
- **Stop when the search is done.** The search is done when the newest, most direct source is in hand and further searches bring nothing new.

## Reporting

- Report what was found, from which source, and its date.
- When nothing is found, say where you looked. Nothing found is not proof that the thing does not exist.
- What the user has said is observed. A search does not overrule it. When a source disagrees with what the user said, report both.

## Check before reporting

Before reporting a result, check: the source was opened, not only its snippet; a newer version was looked for; the source is the most direct one; more than one search was run; and the report gives the source and its date.
