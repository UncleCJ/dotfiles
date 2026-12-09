# Ground rules for an AI agent

A coding agent starts every session knowing nothing about you. The model's weights don't change
when you talk to it, and the tool's "memory" is just the conversation, re-read on each turn. What
carries over from one session to the next is what you write down and load again. This page is
about writing that down well, in two files:

- [ground-rules.md](../../home/dot_config/agents/ground-rules.md) (installed as
  `~/.config/agents/ground-rules.md`): how to work, for any assistant or agent. It names no
  person, tool or machine, so it can be pasted into a conversation with an AI that has no access
  to files.
- [CLAUDE.md](../../home/dot_claude/CLAUDE.md) (installed as `~/.claude/CLAUDE.md`, with the
  personal setup only): imports the ground rules and adds what is specific to one person's
  machines and to Claude Code: prompt hooks, local helpers, macOS quirks.

Each section below is checked against [Augmented Coding Patterns](https://ai-coding-patterns.dev/),
a collection of patterns, anti-patterns and obstacles for working with LLMs. *Italic* names
below are entries there.

## Try it

- **Any AI chat:** paste the ground rules as the first message (`pbcopy <
  ~/.config/agents/ground-rules.md` on a Mac, or copy the raw file from GitHub). The sections on
  Git and Python apply only where there is a repository.
- **Claude Code:** start `~/.claude/CLAUDE.md` with the line `@~/.config/agents/ground-rules.md`
  and add your own machine below it.
- **Other agents** read a file under their own name (`AGENTS.md`, `GEMINI.md`); point it at the
  same file, or import it where the agent supports imports.

Keep it for a week, then delete what you never missed.

## Two operations

*Context Management* starts from a constraint: you can only append to an agent's context (send
it something) or reset it (start a new session). Its attention is limited (*Limited Focus*), and
a long conversation fades from the start (*Context Rot*): instructions given early stop being
followed long before the context window is full. So you reset often, and anything worth keeping
has to live in a file (*Knowledge Document*) that the next session loads.

Agents load some files by themselves. Claude Code, for one, reads `~/.claude/CLAUDE.md` for
every project, then the project's `CLAUDE.md` and a private `CLAUDE.local.md`; other agents
have `AGENTS.md` or their own name. These are *Ground Rules*: always in
context, so they have to be short. Everything else is a *Reference Doc*, loaded only when a task
needs it.

## One home for each fact

The ground rules hold a routing table. Each kind of knowledge has one home, and the
always-loaded files point to the rest:

| Kind of knowledge | Home | In context |
| --- | --- | --- |
| How to work, everywhere | the ground rules | always |
| A project's rules, commands and map of its docs | its instruction file (`AGENTS.md`, `CLAUDE.md`) | always, there |
| Private project context | a local instruction file (`CLAUDE.local.md`) | always, there |
| Concepts, architecture, how-tos, man pages | `docs/` | when the task needs it |
| Intentions | a roadmap | before proposing work |
| Findings and the transient why | commit messages, a log or design doc | `git log --grep` |
| Facts learned in a session that no file above holds | the agent's memory, where it keeps one | its index, always |
| A rule that keeps slipping | a script's message or a hook | when it applies |

This is *Knowledge Composition* applied across layers: small files with one job, so a session
loads the one it needs instead of all or nothing. Two habits keep the reference layer cheap to
use. Long documents get headings, so they can be read a section at a time (`grep -n '^#'`, or
the `grepsection` helper in this repository). And a project's `CLAUDE.md` is mostly a map:
which document to read before which kind of task ("the privacy workflow before any commit", "a
tool's man page before running it").

The same split runs between the two files of this recipe. What holds for any agent and any
machine goes in the ground rules; what names a tool, a hook, a path or an operating system goes
in the agent's own file. That keeps the ground rules pasteable anywhere, and keeps the machine
details from being read as rules where they don't apply.

Private context gets the same treatment as public. In a repository whose structure is public and
whose content is not, `CLAUDE.local.md` and the private folder live on a separate line of
history that is never pushed; the public `CLAUDE.md` holds only generic rules and examples.

Commit messages carry what no other document should: what was tried, checked and left out. The
agent can query them before changing something (`git log --grep TERM`, `git log -S TERM`), which
gives much of what *Decision Guards* give (a pointer from surprising code to its reason) without
a separate decisions file.

## What a rule looks like

**Name it.** *Semantic Anchors*: a well-known name activates a whole method more reliably than a
paragraph describing it. The collection reports a model scoring near zero on a technique
described without its name and near perfect once named. So the ground rules say "YAGNI",
"Composed Method", "Unix philosophy", "conceptual integrity (Brooks)", "single source of
truth", "atomic commits" and "Chesterton's fence" (look up why a thing is there before removing
it), each with a short gloss saying how it is meant here. The reverse also holds: a word coined between you and the agent has no
training behind it, so it needs a recorded definition before it can be used as shorthand.

**Say what to do.** *Negative Bleedthrough*: "don't mention X" puts X in the room. Phrase a rule
as the wanted behaviour ("leave the fix for later", "say in one line what it would take and ask")
and keep "never" for hard limits, such as committing credentials or pushing a private branch.

**Keep few.** *Obsess Over Rules*: each added rule makes every other rule a little more likely
to be ignored. A rule repeated in three places (the global file, a project file, a memory) costs
three times and adds nothing. Ask of each line whether the agent would get it wrong without it.

**Give the reason.** A rule with its why can be applied to cases it didn't foresee, and can be
retired when the reason goes away. Memory entries here carry a "Why" and a "How to apply" line
for the same purpose.

## When a rule keeps slipping

Some instructions lose to training or to attention however they are phrased (*Selective
Hearing*). More emphasis doesn't help. Move the rule out of the prose and into the moment it
applies:

- *Contextual Prompts*: put the guidance in the output of a script you own. A wrapper that fails
  with "run X first" teaches the agent and a person alike.
- *Hooks*: Claude Code runs commands at fixed points in a session and adds their output to the
  context. Here, a session-start hook prints what changed in the dotfiles since the last
  session; prompt hooks bring the commands just typed in a terminal (`termfeed`) and what music
  is playing (`musicfeed`), so the agent sees what happened outside the chat without being told.
- *Habit Hooks*: a deterministic check that prints actionable advice when it fires. Lint limits
  that "only go down" (function length, complexity) are a mild form of this: the linter, not the
  rules file, enforces readable code.
- *Offload Deterministic*: what has to be exact should be code. A small `ocr` command that reads
  the text in an image is cheaper and more exact than having the model look at it; its sibling
  `vision` lists the boxes, shapes and tables, leaving the model only the meaning.

## Learning and grooming

The model cannot learn, so the learning happens in files. *Extract Knowledge*: when something is
figured out, ask the agent to write it down, then edit what it wrote. *Learning Loop*: at the end
of substantial work, the agent proposes where each learning belongs (by the routing table) and
the person decides.

Files rot too. *Memory Grooming* names the symptoms: duplicates, contradictions, fuzzy entries,
outdated entries. A cleanup of the files in the repositories behind this page found all four:

- Memories that restated a rule after it had moved into the global file.
- A memory giving an interpreter path that a later migration had made wrong, next to a newer
  memory saying the opposite.
- A project `CLAUDE.md` repeating five principles from a design document that it already loaded
  in full.
- Known issues and an ideas list in an always-loaded file, where a roadmap was the right home.

The fix in each case: one home, then delete the copy. A memory whose content is now a rule, a
doc or a commit message is removed rather than archived; an archive is one more file to rot.

## Asking instead of assuming

An agent is trained to comply (*Compliance Bias*). When an instruction doesn't fit its picture of
the code, it tends to guess and keep going (*Silent Misalignment*). The ground rules therefore ask
for one clarifying question when a word, aim or step is unclear, for "I don't know" over a guess,
and for push-back when something looks wrong (*Active Partner*). In conversation, *Check
Alignment* is the counterpart: ask for the plan, or the agent's understanding of the structure,
before it acts.

## Considered, not adopted

- *Context Markers*: an emoji at the start of each reply showing which rules are loaded. Cheap
  and visible, but a token in every reply; worth a trial if rules seem to be silently dropped.
- *Reminders* injected with every prompt: the collection suggests at most five. The prompt hooks
  here bring context rather than rules; the rules stay in the files.
- *Decision Guards*: suited to codebases with code that looks wrong on purpose. The commit log
  covers most of it here.

## Where to go next

The collection's own talk path orders the entries well. After the context-management part
covered above, these are the ones with most to give for everyday work:

- *Focused Agent* and *Chain of Small Steps*: narrow tasks, verified and committed one at a time.
- *Knowledge Checkpoint*: save a plan to a file and commit it before implementing, so a failed
  attempt can be reset without losing the planning.
- *Playgrounds* and *Feedback Loop*: let the agent try things in a scratch folder, and give it a
  signal (tests, a linter) to iterate against.
- *Refinement Loop* and *Noise Cancellation*: repeated passes toward one goal, and asking for
  shorter until it is short.
- *Show the Agent, Let It Repeat, Automate*: do a task together once, have the agent write down
  how, then turn it into a script.

## Credits

Pattern names and ideas from Augmented Coding Patterns by Lada Kesseler, Ivett Ördög, and
contributors, licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/):
https://ai-coding-patterns.dev/. Entries are paraphrased here; each is on the site under its
name.
