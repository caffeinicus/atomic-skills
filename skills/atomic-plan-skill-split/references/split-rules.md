# Split rules

## Split signals

A skill probably holds more than one responsibility when any of these are true:

| Signal | Example |
|--------|---------|
| The description needs "and" to say what it produces | "Researches keywords **and** writes the post **and** schedules social" |
| It writes more than one file or deliverable | an outline, a draft and a tweet thread |
| A caller could want one part without the rest | "just give me the headlines" from a full landing-page skill |
| Parts have different inputs | keyword research needs a topic; social posts need the finished draft |
| It mixes read-only analysis with writing or side effects | scanning a diff, then committing |
| It mixes live state with stable context | reading `git diff` and also defining brand voice |
| It mixes judgment with production | scoring drafts, then rewriting them |
| A step is useful on its own in other workflows | a "summarize the call" step inside a sales follow-up skill |
| The body is far over ~150 lines, or `references/` serve unrelated steps | |

Not a reason to split:

- A step that never runs alone and has no use elsewhere (validation, formatting, a final checklist).
- Several checks feeding one verdict (a risk scan checking secrets, debug output and migrations is one job).
- Length alone, when the content is one job: move detail to `references/` instead.

## Default conventions

Use these when the target repo has no conventions of its own.

**Name:** `<domain>-<verb>-<object>`, lowercase, hyphens, at most 64 characters, equal to the folder name.

**Domains:** `ctx` (shared context), `mkt` (marketing), `dev` (software development), `atomic` (skills
that work on other skills). Other domains such as `ops` or `sdk` are fine when the source skill is in one;
list a new domain under Open questions.

**Verbs:** `capture`, `define`, `research`, `draft`, `write`, `review`, `score`, `scan`, `plan`, `summarize`.

| Verb | Use for |
|------|---------|
| capture | recording facts the user supplies |
| define | settling a decision such as an ICP or a spec |
| research | gathering outside information |
| draft | a first full version of a long deliverable |
| write | short finished copy or messages |
| review | judging something against criteria |
| score | rating options numerically |
| scan | read-only checks of live state |
| plan | ordering work or proposing structure |
| summarize | condensing an existing source |

**Artifacts:** each skill writes one file, `.atomic/artifacts/<artifact-id>.md`. Shared, slow-changing
context goes in `.atomic/context/`. Artifact ids are kebab-case nouns and are the only coupling between
skills, so pick them with care.

**Each new skill body:** Job (one sentence), Inputs (what to do when a required one is missing), Procedure,
Output (path and template), Done when (a checklist).

## Worked example

Source: `blog-launch` (210 lines) researches keywords, outlines, drafts the post, writes social posts and
publishes to the CMS.

| Proposed skill | Output | Inputs |
|----------------|--------|--------|
| `mkt-research-keywords` | keywords | topic from the user |
| `mkt-plan-post-outline` | post-outline | keywords (required), icp (optional) |
| `mkt-draft-blog-post` | blog-post | post-outline (required) |
| `mkt-write-social-posts` | social-posts | blog-post (required) |

Publishing to the CMS is a side effect, not an artifact; list it under Open questions as a candidate
`ops-` skill or a step the orchestrator leaves to the user.
