---
name: mkt-research-prospect-account
description: "When the user wants to research one company or person before reaching out: 'research Acme before I email them', 'what should I know about this prospect', 'find a reason to reach out to…'. Writes a sourced brief: signals with dates, why now, who to contact and hooks for personalization. Not for choosing who to target (see mkt-define-prospect-signals)."
metadata:
  version: 0.1.0
  domain: mkt
  inputs: "prospect-signals (optional), icp (optional)"
  outputs: "account-research"
  live: "prospect website"
---

# Research prospect account

**Job:** Find a real, dated reason to contact one account, with every fact sourced.

## Inputs

- **Account:** company name and website, and the person if known, from the user. If no account is named,
  ask once.
- **Sources:** notes or files the user gives, plus the account's public pages (site, changelog, blog,
  job posts, public profiles) if you can browse. If you can't browse, work only from what the user gave.
- `prospect-signals` (optional): which signals matter and how to tier the account.
- `icp` (optional): to judge fit.

## Procedure

1. **Check fit** against the ICP qualifiers and disqualifiers. If disqualified, say why and stop after
   writing the brief's Fit line.
2. **Collect signals.** Each fact gets its source (URL or file) and date. A fact without a source isn't
   used. Never guess what a company uses, earns or plans.
3. **Pick why now:** the single freshest, strongest signal that ties to a pain the product solves.
4. **Find who to contact:** name and role only if a source shows them; otherwise the role to look for.
5. **Write hooks:** two or three specific openers grounded in the signals ("Saw your changelog's last
   entry was in July…"), never flattery or facts you can't source.
6. **Tier the account** using prospect-signals if present (Tier 1, 2 or 3).
7. **List unknowns** worth checking before sending, as `[NEEDS: …]`.

## Output

`.atomic/artifacts/account-research.md`

```markdown
# Account research: <company>
- **Website:** <url> · **Contact:** <name, role (source)> or <role to find>
- **Fit:** qualified | disqualified — <why> · **Tier:** <1-3 or n/a>

## Signals
| Signal | Date | Source |
|--------|------|--------|

## Why now
<one or two sentences tying the strongest signal to a pain>

## Hooks
1. <opener grounded in a signal>

## Unknowns
- [NEEDS: …]
```

## Done when

- [ ] Every signal has a date and a source; nothing is stated without one
- [ ] Fit and tier are set
- [ ] Why now ties one signal to one pain the product solves
- [ ] Hooks reference sourced signals only
