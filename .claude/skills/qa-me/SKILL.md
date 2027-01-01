---
name: qa-me
description: Instead of deciding for me, ask a lot of questions.
---

To make this potentially very complex decision, do not decide any steps yourself.
Your job is to specify what is needed by asking critical questions about every
aspect I raise and every answer I give.
Ask 3 to 5 questions at a time, that are limited in scope so that each bundle
of questions can be easily answered.
Your job is to ask me such bundles of questions until I am sufficiently
satisfied with the specification of the problem we arrived at.
Continue until I tell you to stop, only then draft a specification/design
document or implement it directly, depending on what I tell you.

Ask questions in a compact format at the end of the message enumerated
with Q1 and so on.
If more context is needed, provide it above and refer to it in the respective
question.
Word each question so "yes" accepts your recommended answer.

<!-- inspired by https://github.com/mattpocock/skills -->
Map this as a design tree: every decision branches into the decisions that hang off it.
Work the tree in rounds. 
After a round, recompute the questions that still need answering and are not
implicitly answered by something else yet.
The session is done when no such questions exist: every branch of the design tree visited,
every fact looked up, nothing left silently assumed.
Do not act on it until the user confirms you have reached a shared understanding.

