---
name: percipuum
description: "Use before every reply to a user, in a chat or a voice conversation, and whenever a reply would use a shorthand term: a phrase the agent coined, a label, an abbreviation, or a name taken from a file or a code base. It says what a percipuum is, after Peirce, James and Dewey, and it gives the steps to establish a term with the user, to verify from the user's own words that the term is shared, to grade the strength of a shared term from 0 to 3, and to let the strength decay when the term is not renewed. It reads and keeps the list of the terms established with the user, which is held per user in the user's memory. Use it even when a term feels established, because the agent's feeling that a term is shared is the thing that fails. The california-grammar skill depends on it, so load it when that skill is loaded."
---

# Percipuum

v0.5, 13 December 2026

An agent coins shorthand as it works: a name for a kind of job, a phrase for a state of the data, a label taken from a file. After a few uses the shorthand feels established to the agent. The user has met it once, in passing, or has not met it, and has to stop reading and ask what it means. This skill gives the test that the agent's feeling lacks. A term is shared when the user's own words show it, and the list in the user's memory records how strongly.

The user gave the skill on 4 December 2026, after asking what two of the agent's terms meant, "refresh job" and "stored no row":

- "you keep trying to use shared jargon that you think you've established as a persipum but your sense of what is established as percipum is flawed"
- "whenever you think you have a shared persipum for a definition of a shorthand jargon you're going to use you will somehow reference that"
- "with the user you have a list of every precipium you've established and then the strength of that precipum and then decay of that precipum if it's not renewed and reused"

The message spells the word several ways. The word is Peirce's percipuum.

## What a percipuum is

- **Peirce's word.** Peirce (1903) gave the name percipuum to "the percept as it is immediately interpreted in the perceptual judgment." The percept is the thing seen or heard. The perceptual judgment is what the perceiver takes the thing to be, at once and with no reasoning. The percipuum is the two together: the thing as taken.
- **The word in this skill.** Peirce wrote of one perceiver and of things perceived. The user uses the word for a term and for two parties, and this skill follows the user. A term is a percipuum for a reader when the reader takes its meaning at once, on reading it. A term the agent coined is a percipuum for the agent from the first use. Whether the term is a percipuum for the user is a separate fact, and only the user's words show it.
- **Shared.** A shared percipuum is a term that the user and the agent both take at once, in the same sense. Peirce (1906) called the whole of what a speaker and a listener both understand, before a sign can do its work between them, the commens. The list is the agent's record of the commens with the user, one term at a time.
- **The test.** James (1907) tests a notion by tracing the practical difference that it makes. A term is shared when it makes the right practical difference in what the user does: the user uses the term, or acts on a sentence that turns on it, and the use or the act fits the meaning.
- **Its origin.** Dewey (1925) puts meaning in communication, whose fruit is participation and sharing. A term is established with the user, in the work the two do together. A term is not announced to the user.
- **Its grades.** Peirce (1878) names three grades of clearness of an idea: familiarity with it, a definition of it, and a grasp of its practical bearings. The strengths below follow the three grades.

## Establish a term

Prefer no new term. A thing said in plain words each time needs no entry in the list, and plain words do not fail. Coin a term only for a thing that the work will name many times.

A term comes to be shared by one of two routes.

1. **The user's own word.** When the user has a word for a thing, use that word, in the user's sense. The user's word needs no introduction to the user. The agent's reading of the word does need a check: when the user has not said what the word means, say once in plain words what you take it to mean, so that the user can correct it.
2. **Introduction.** To offer a term of your own, say what the thing is in plain words where the term first stands, and give the term beside it: "a refresh job, a run that the product starts on its own to fill in what its files lack." An introduction offers a term. It does not establish one.

## Verify that the term is shared

The evidence is in the user's own messages, and never in the agent's.

Evidence for:

- The user uses the term in the user's own sentence, in the same sense.
- The user says the meaning back, or corrects it.
- The user acts on a sentence that turns on the term, such as by answering the question it asked, and the act fits the meaning.

Evidence against:

- The user asks what the term means.
- The user uses another word for the same thing. The user's word is then the term, and the agent's term is dropped.
- The user's use or act does not fit the meaning.

Not evidence:

- the number of times the agent has used the term;
- the user's silence;
- an introduction many messages back, because the user skims a reply and does not hold earlier messages in mind;
- a file the user has not read, such as a code comment or a deploy document, however often the term stands there.

## Measure the strength

Grade each term from 0 to 3, by the best evidence in the user's words.

| Strength | What the user's words show | How to write the term |
|---|---|---|
| 0 | Nothing, or evidence against | Do not use the term. Say the thing in plain words. |
| 1, familiarity | The agent introduced the term in this chat, and the user went on without a question | Give the meaning beside the term each time. |
| 2, definition | The user said the meaning back, corrected it, or acted on a sentence that turns on the term, and the act fit | Give the meaning beside the term at its first use in a reply. |
| 3, practical bearings | The user used the term in the user's own sentence, in the same sense | Use the term alone. |

Evidence against sets the strength to 0 at once, whatever it was. The term returns only by a new introduction and new evidence.

## Decay

A shared term weakens when it is not used. The user works in many chats, and a term from one chat is not in mind in the next.

- An entry holds the date it was last renewed. New evidence for the term, in the user's words, renews the entry.
- Take 1 from the strength for each 30 days since the renewal, down to 0. Write the term at the strength that remains.
- The user's own word does not decay for the user. Check your reading of it again when the user's use of it seems to have changed.
- The 30 days is a starting value, set on 4 December 2026 with no source. Change it when the list shows that terms fail sooner or last longer.

## The list

The list of the terms established with the user is held per user, in the user's memory, as a file named percipuum-terms. The skill holds no list, because a term is a percipuum only for the people who share it: a list kept for everyone would be shared by no one. Memory already keeps a file for each person the user names for the same reason. The list is written in XML: a percipua element of term elements. A term element holds the term's name, its meaning in plain words, who coined it, its strength at the last renewal, the date it was established, the date it was last renewed, and the evidence: the user's words, quoted, with their date.

- **Read.** Read the list when this skill loads, after the repository lists of the next section. Before a reply uses a term, find the term in the list and take the strength that remains after decay. A term that is not in the list has strength 0, unless the user's words in this chat give it more.
- **Write.** Change the list in the user's memory when the evidence appears: add an entry, raise or lower a strength, or renew a date. Quote the user's words as the evidence. An entry with no words of the user's is not an entry.
- **Save.** Save the list when its entries change, as the skill do-not-ask-what-to-do says, and say in one sentence which entries changed. Where the session has no user memory, the list starts empty and holds for the chat alone.
- **The user's part.** The list is kept with the user. The user can read it, correct a meaning, or strike a term, and the user's correction is evidence.

## Repository lists

The people who use a repository share the jargon of its field, so each repository holds a list of that jargon in a file named terms.xml at its top. The repository's name is the list's prefix, as in product-development/terms.xml. A repository that serves two communities holds a second list in a folder named for the second one, as in cife-research-method-skills/cife/terms.xml. The lists form a tree: a repository's list is a branch, and the user's own list in the user's memory is the last leaf.

- **Form.** A repository list is a percipua element with the attributes repository and field, and term elements. A term element holds the term's name, its meaning in plain words, its source, and member-strength, the strength the term starts at for a member of the field. A repository list names no person and holds no person's words.
- **Read.** When a repository is loaded, read its list, and the list of any skill folder that the work uses.
- **A member.** For a user who works in the field, a term on the list starts at its member-strength. The user's own words raise or lower it, as for any term.
- **A new user.** For a user new to the field, a term on the list starts at 0. The list is then the set of terms to teach: introduce each term with its meaning the first time a reply uses it, and record the user's words as evidence in the user's own list.
- **The leaf holds.** Where the user's own list and a repository list differ on a term, the user's list holds, because it rests on the user's own words.
- **Write.** Add a term to a repository list when the repository's skills use it as jargon of the field, with a published source for its meaning or the skill file that uses it.

## Check before sending

Before sending a reply, find each shorthand term in it: a phrase you coined, a label, an abbreviation, a name taken from a file or a code base. Take each one's strength from the list and from the user's words in this chat, and write the term as the table says. A term with no evidence has strength 0, however familiar it feels, because the feeling is your percipuum and not the user's. A list of steps does not check the reply; this step does.

## The sources named above

- Charles S. Peirce, the 1903 paper on telepathy and perception, Collected Papers 7.642 and 7.643, for the percipuum. Not read for this skill. The sentence quoted above was read on 4 December 2026 in search excerpts of two articles that quote it: the Project MUSE summary of "Peirce's Theory of the Perceptual Judgment: An Ambiguity," https://muse.jhu.edu/article/229449/summary, and the article at https://revistas.pucsp.br/cognitiofilosofia/article/download/30213/21690.
- Charles S. Peirce, draft of a letter to Lady Welby, 9 March 1906, for the commens (The Essential Peirce, volume 2, page 478). Not read for this skill. Read on 4 December 2026 in a search excerpt of an article that quotes the passage, "Peircean semiosis as the process for the making of meaning," https://doi.org/10.1515/css-2021-2046.
- Charles S. Peirce, "How to Make Our Ideas Clear." Popular Science Monthly, volume 12, January 1878, pages 286 to 302. Read in a search excerpt on 4 December 2026, in the copy at https://web.stanford.edu/class/history34q/readings/Peirce/Peirce_MakeOurIdeasClear.html, with the article "Charles Sanders Peirce: Pragmatism" of the Internet Encyclopedia of Philosophy for the three grades, https://iep.utm.edu/peircepr.
- William James, Pragmatism: A New Name for Some Old Ways of Thinking, 1907, Lecture II, "What Pragmatism Means." Read in a search excerpt on 4 December 2026, in the copy at https://standardebooks.org/ebooks/william-james/pragmatism/text/chapter-2.
- John Dewey, Experience and Nature, 1925, chapter 5, "Nature, Communication and Meaning." Read in a search excerpt on 4 December 2026, https://muse.jhu.edu/books/9780253009005/9780253009005-12.pdf.
