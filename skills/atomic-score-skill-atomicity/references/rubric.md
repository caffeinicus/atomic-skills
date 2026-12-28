# Atomicity rubric

Total 100. Score what the skill says, not what it could mean.

## Single job (25)

- **25:** the job fits one sentence with no "and" between results; every procedure step serves that result.
- **15:** one main job plus a small extra that could reasonably stand alone (e.g. also posts a summary).
- **5:** two or more jobs a caller could want separately.
- **0:** a workflow of several jobs (research, then draft, then publish).

## One output (20)

- **20:** exactly one artifact, declared, with a fixed path and template.
- **12:** one deliverable, but its path or template is not stated.
- **5:** one main output plus side files.
- **0:** several deliverables.

## Declared inputs (15)

- **15:** every input named with where to find it, required or optional marked, and what to do when a
  required one is missing (ask once or name the upstream skill; never invent).
- **8:** inputs named, but no missing-input rule or no required/optional marking.
- **0:** inputs implied or undocumented.

## Trigger description (15)

Three points each:
- starts "When the user…" (or the house equivalent);
- says what it produces;
- includes real phrases a user would type;
- names the nearest sibling or what it is not for;
- at most 500 characters.

## Size (10)

- **10:** body at most ~150 lines, depth in `references/`.
- **5:** 151-250 lines.
- **0:** over 250 lines, or references that serve unrelated jobs.

## Verifiable finish (10)

- **10:** a "Done when" checklist an outside agent can check against the output.
- **5:** a checklist with vague items ("looks good").
- **0:** none.

## Bounded side effects (5)

- **5:** says what it reads and writes; anything beyond its one output (commits, publishing, editing other
  files) is either absent or stated. Reads of live state are declared.
- **0:** changes things beyond its output without saying so.
