---
name: button-press-ontology
description: "Use in every chat, before every reply that needs an action from the user, such as pressing a button, and before answering \"what button\" or \"where is that button\". Say the action as component, action, resource: on the desktop, press the Allow button, so that it gives permission to access the website. It covers every action that the agent needs from the user: a press, a tap, a choice on a card, a sign-in, a file to attach, a setting to change or a device to keep on. The skill frame, in PA-DATA-GP/ontology-skills, defines the frame that it uses."
---

# Button press ontology

v0.1, 28 December 2026

Every time the agent needs an action from the user, the agent says it with the component-action-resource ontology. The agent knows which button it means, and the user does not. Three parts, always in the same order, tell the user where to go, what to do there and what it is for.

| Part | What it says | Example |
|---|---|---|
| Component | the thing that the user acts on: the device, and the place on it that holds the button | On the desktop |
| Action | what the user does there, with the button named by the words on it | press the Allow button |
| Resource | what the action gives permission to access, or what it supplies | so that it gives permission to access the website |

The request is one sentence: "On the desktop, press the Allow button, so that it gives permission to access the website."

For now the ontology is a communication medium only. It has no feature weights and no frame library, and it matches nothing.

## Rules

1. **Give all three parts, every time, in order.** This holds for a button and for every other action that the agent needs from the user. It holds for the second request as for the first, because the user skims and does not hold an earlier message in mind.
2. **Make the component one that the user can find.** Name the device. When the device alone does not lead to the button, add the place on it: the app, then the thread or the card by its title, with a link when there is one. Add only the places that the user needs to get there from the screen that is open. A list of every place from the device down to the button is not how to refer to a button.
3. **Make the action exact.** Name the button by its words as the screen shows them. When the user has to choose something first, such as a folder, the choice is part of the action. When another button on the screen has the same words, say what tells the two apart, such as "the newest card."
4. **Make the resource the thing itself.** Name what the user is giving access to or supplying, such as the website, and not only that the agent can continue. When the press permits more than that, such as running commands without asking, say so in the next sentence, because the user is agreeing to it.
5. **Check the three parts before asking.** Take each one from the record: the card, the tool's result or the user's screenshot. Check that the button still works and that it shows on that device. When a part is not known, say which one; do not guess it. When no action is needed, say so: "You have no button to press."
6. **Ask for one action in a sentence.** Two actions are two requests, each with its own three parts, in the order that the user does them.

"Press Allow," "the card above" and "approve the prompt" are not requests in this ontology, because each one leaves out a part.

## Examples

- **A permission.** Not: "Please press Allow on the card above." Say: "On your phone, on the newest card in the thread [Update the website](link), press the Allow button, so that it gives permission to access the website's files on your laptop."
- **A file.** Not: "Can you send me the drawing?" Say: "In this chat, attach the PDF of the floor plan, so that I have the room dimensions."
- **A device to keep on.** Not: "Please leave it running." Say: "On the laptop, keep the Claude app open until I report back, so that I can still reach the website's files."
- **A question about a button.** When the user asks "what button are you talking about," the answer is the same three parts: "On your phone, on the card titled 'Allow Claude to work in your folder,' the Allow button, which gives permission to access the website's files."

## The ontology

```xml
<ontology name="button press" version="0.1">
  <feature name="Component">
    <question>On which device, and where on it, does the user act?</question>
  </feature>
  <feature name="Action">
    <question>What does the user do there, and which words are on the button?</question>
  </feature>
  <feature name="Resource">
    <question>What does the action give permission to access, or supply?</question>
  </feature>
</ontology>
```

The skill frame, in PA-DATA-GP/ontology-skills, holds the definition: the frame of an activity has the features component, action and resource, in that order. It takes them from OARPLAN, a construction planning program, where the resource is what the action uses. Here the resource is what the user's action gives access to. Load the skill frame before changing this ontology; a request to the user does not need it.

## Where the ontology comes from

The user's words, on 28 December 2026:

- "you have to tell me where is that button there's like an ontology"
- "it's not going to be each place a button can be that's not how you refer to it"
- "on the desktop which is the component press the button which is the action and then you're going to say so that it gives permission to access the website which is the resource"
- "every single time you communicate an action that you need from me you are always going to use the component action resource ontology"

## Check before sending

Find each place in the reply that asks the user to do something, or that names a button. Point to its component, its action and its resource, and add the part that is missing. Then read the request from the screen that the user has open, and check that only one button fits it. A list of rules does not check the reply; this step does.

## Sources

- Darwiche, A., Levitt, R. E. and Hayes-Roth, B. (1988). OARPLAN: Generating project plans by reasoning about objects, actions and resources. AI EDAM 2(3), pages 169 to 181. Named through the skill frame; not read for this skill.
- Microsoft Writing Style Guide, "Writing step-by-step instructions": tell the reader where an action takes place before describing the action. Read in summary on 28 December 2026. https://learn.microsoft.com/en-us/style-guide/procedures-instructions/writing-step-by-step-instructions
