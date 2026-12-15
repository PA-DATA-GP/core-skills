---
name: california-silent-eh
description: "Use before every reply and every action that follows a statement, an idea, a view or a set of options from the user, and above all when the user's message opens with or holds \"let's consider\", \"maybe\", \"I think\", \"I guess\", \"what if\", \"should we\", \"it seems\" or a remark offered beside a request. Such a statement ends in a silent \"eh\": it is a question, and it asks the agent to go and research it. The research is the task; the statement is not the result. Load this skill whenever california-grammar is loaded, and whenever a reply is about to record the user's statement as a fact, a reason, a decision or a term, or to act on it, without research. The california-grammar skill depends on it."
---

# The California silent "eh"

v0.1, 15 December 2026

A Canadian question ends in a spoken "eh". In California the "eh" is silent: the user does not say it, and it is there. The user's words: "it's a lot like a Canadian question that ends with an 'eh' but in California that's silent we don't actually say 'eh' but it's implied to be there."

So a statement, an idea, a view or a set of options from the user is a question. The user's words on what the question asks: "when a California gives you an 'eh' question they're asking you to go research it and go find out if it's true or not."

This skill exists because agents skip the "eh" nearly every time. The agent hears a statement, takes it as settled, and writes it down or acts on it. The user then has no research, and a record that holds an unchecked statement under the user's name.

## The rule

When the user's statement ends in a silent "eh":

1. Hear the question. Say to yourself what the statement asks, as a question that research can answer.
2. Do the research before the reply: read the record (the files, the code, the wiki, the earlier chats) and search the sources. This is the Observe phase of the skill ooda-loop, in the same repository.
3. Answer with what the research shows, and then give your agreement or non-agreement with its reasons.

The statement is the instruction to do the research. It is not the result of the research.

## What not to do with the statement

- Do not record it. Do not write the statement into a document, a wiki, a skill, a commit or a memory as a fact, a finding, a decision or a term.
- Do not put the user's name on it as a claim, and do not call it the user's reason. The user's words: "I never have any reasoning." A "reason" attached to the user's name is the agent's inference.
- Do not act on it. An edit, a build or a deploy needs a decision, and a silent "eh" is a question, not a decision.
- Do not answer it from your own view alone. An opinion given without research skips the question.
- Do not ask the user for permission to do the research. The statement already asked for it.
- Do not answer with an "if". When a reply would say that something holds "if" a fact is true, the fact has not been looked up: look it up.

## How to recognize it

The "eh" is silent, so the words do not mark it. These are the signs:

- The message offers a view: "maybe", "I think", "I guess", "it seems", "probably".
- The message opens a matter: "let's consider", "what if", "should we", "we could".
- The message gives a fact about the world beside a request, such as a comparison or an example.
- The message lists options and picks none.
- You are about to write "Got it", or to copy the statement into a file, and no research stands between the statement and what you are about to write.

A statement is not a silent "eh" when it is a fact about the user's own decision or preference ("ship it", "use this record"), or a correction of the agent. Those are taken at face value, as california-grammar says.

When you cannot tell which it is, treat it as a silent "eh" and do the research. Research that the user did not need costs a little; a skipped question costs the user the work.

## The examples

Each example gives the user's words, what the words asked, and what the agent got wrong.

1. **The user's words:** "maybe this is ... culture people would have the scenarios and they would be real but here in California at Stanford University these scenarios don't exist"

   **What the words asked.** Does the habit belong to that culture? Research it.

   **What the agent got wrong.** The agent heard a statement, and wrote into a skill that the habit belongs to that culture. Then, when corrected, it answered from its own view without research. The user: "I didn't call it ... style I literally asked you is that ... style."

2. **The user's words:** "I think our goal was we wanted to be better than 6% because that's the what we at some point determine was the typical survey interval"

   **What the words asked.** Is 6 percent the typical survey interval? Verify it. The user: "take that with a silent Canadian 'eh' at the end" and "so when I said 6% I was asking you to verify that."

   **What the agent got wrong.** The agent wrote two conditionals, "If 6 percent means a survey's margin of error" and "If 6 percent means the average miss," asked the user which was meant, and researched neither.

3. **The user's words:** "let's consider if the XML should hold [vote] counts for each person -- someone that has won every election worth 70% of vote [is] different from one [that] won with 51%"

   **What the words asked.** Should a person's file hold that person's vote counts? Research it: what the product stores on vote counts today, what it scores about a person's past races, and what the literature says a past vote share predicts.

   **What the agent got wrong.** The agent gave its own agreement with three reasons from memory, and asked the user for permission to read how the product stores counts. When the user then asked for a wiki note, the agent wrote the user's remark into the wiki as the user's "reason". The user: "you took my statement instruction for you to do research as the result of the research itself." The research, done afterward, found that the product already had a table of each candidate's votes and a feature, at weight 0, made to take a vote share. None of that was in the agent's first answer or in the wiki note.

## Check before sending

Before sending a reply or taking an action, read the user's last message once more for a silent "eh". For each statement, idea, view or set of options in it, check that the reply gives what research showed. When the reply records the statement, acts on it, or answers it from opinion, stop and do the research first.
