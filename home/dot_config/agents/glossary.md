# Glossary

Established terms from software, organisations and their folklore, used as shorthand. When I
use one, it means what its entry says; read the entry rather than guess. One term per
`##` heading, alphabetical: `grepsection TERM` or `grep -n '^## ' FILE` finds it. Meanings are
paraphrased; the link is the source. A term that names my own idea, not an established one,
does not belong here.

## Advice process

Anyone may make any decision, after seeking advice from everyone meaningfully affected and from
people with expertise in the matter. Advice is weighed, not obeyed; the decider owns the
outcome. For an agent: before a change that touches others' files, settings or habits, ask
first, then decide.
[Reinventing Organizations wiki](http://www.reinventingorganizationswiki.com/Decision_Making).
See also: RFC, BOLD, revert, discuss.

## Attention economy

When information is abundant, attention is the scarce resource, and it has to be allocated
(Herbert Simon, 1971; the name "attention economy" came later). For an agent: every line of
output and every question spends the reader's attention; spend it on what matters.
[Wikipedia](https://en.wikipedia.org/wiki/Attention_economy).

## Bike-shedding

Also Parkinson's law of triviality (1957): a group gives most of its time to what is easy to
grasp (the bike shed's roof) and little to what is hard and important (the reactor). Saying
"bike-shedding" means: we are polishing the trivial; move to the hard part.
[Wikipedia](https://en.wikipedia.org/wiki/Law_of_triviality).
See also: Yak shaving.

## BOLD, revert, discuss (BRD)

Wikipedia's way to consensus: make a bold change; if someone reverts it, discuss before
changing again. Useful for surfacing objections and breaking deadlocks; it only works where
changes are cheap to undo. For an agent: in a branch, try the bold version; if I revert it,
talk before retrying.
[Wikipedia](https://en.wikipedia.org/wiki/Wikipedia:BOLD,_revert,_discuss_cycle).

## Bounded context

In domain-driven design, the boundary within which one model, and one meaning of each term,
holds. The same word may mean different things in two contexts; map between them at the
border instead of merging them.
[Wikipedia](https://en.wikipedia.org/wiki/Domain-driven_design).
See also: Domain-driven design.

## Command–query separation (CQS)

Bertrand Meyer's rule for methods: each is either a command that changes state or a query that
returns data, never both. Asking a question should not change the answer.
[Wikipedia](https://en.wikipedia.org/wiki/Command%E2%80%93query_separation).
See also: CQRS.

## CQRS

Command query responsibility segregation (Greg Young): CQS lifted from methods to the
architecture, with separate models for writing and for reading. Not a synonym for CQS.
[Wikipedia](https://en.wikipedia.org/wiki/Command%E2%80%93query_separation#Command_query_responsibility_segregation).

## Conway's law

Organisations design systems that mirror their own communication structure. Read a system's
seams as a map of who talks to whom, and expect a reorganisation to show in the architecture.
[Wikipedia](https://en.wikipedia.org/wiki/Conway%27s_law).

## Domain-driven design (DDD)

Software for complex needs built around an evolving model of the domain, shared in language
between developers and domain experts, and split into bounded contexts.
[Wikipedia](https://en.wikipedia.org/wiki/Domain-driven_design).
See also: Bounded context.

## Happy path

The flow where everything goes as intended: valid input, no errors. Testing only the happy
path is the classic gap. Cartoon:
[MonkeyUser, "Happy Flow"](https://www.monkeyuser.com/2018/happy-flow/).

## Operational design domain (ODD)

From driving automation: the specific conditions (geography, traffic, speed, roads, modes)
a system is designed to work in. Used more widely: the envelope inside which a tool, script or
agent is known to behave; outside it, stop and say so rather than improvise.
[IT Law Wiki](https://itlaw.wikia.org/wiki/Operational_Design_Domain).

## Perverse incentive

An incentive that rewards the opposite of what was intended, such as paying per bug fixed,
which rewards writing bugs. Cartoon: Dilbert, the strip where the bug bounty is announced and
Wally plans to write himself a new minivan.
[Wikipedia](https://en.wikipedia.org/wiki/Perverse_incentive).

## Principle of least privilege (PoLP)

Every module (process, user, program) gets access to only what its legitimate purpose needs.
For an agent: ask for the narrowest permission, token or scope that does the job.
[Wikipedia](https://en.wikipedia.org/wiki/Principle_of_least_privilege).

## Request for Comments (RFC)

A written proposal circulated for comment before it is adopted; the form in which the
internet's standards were made. A way to run the advice process in writing.
[Wikipedia](https://en.wikipedia.org/wiki/Request_for_Comments).
See also: Advice process.

## SQL injection

Untrusted input spliced into a query so that it runs as code. The general lesson: never build
code from data by string concatenation; sanitise or parameterise. Cartoon:
[xkcd 327, "Exploits of a Mom"](https://xkcd.com/327/) (little Bobby Tables).

## Yak shaving

A chain of small prerequisite tasks, each needed before the previous one can go on, until you
are far from the goal you set out for. Coined at the MIT AI Lab in the 1990s (credited to
Carlin Vieri), after a *Ren & Stimpy* "Yak Shaving Day" segment. Saying "yak shaving" means:
note where we are in the chain, and ask whether the yak needs shaving at all.
[TechTarget](https://www.techtarget.com/whatis/definition/yak-shaving).
See also: Bike-shedding.

## Cartoons without a term yet

- [MonkeyUser, "Bottom of the backlog"](https://www.monkeyuser.com/2017/bottom-of-the-backlog/)
- [Agile Cartoons, "FATE: Fake Agile Transformation for Enterprises"](https://agilecartoons.com/2019/09/fate-framework/)
