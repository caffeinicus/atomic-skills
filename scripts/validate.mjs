#!/usr/bin/env node
// Validates every skill against the contract in AGENTS.md. Exit 1 on any error.
import { existsSync, readdirSync } from 'node:fs';
import { join } from 'node:path';
import { ROOT, loadSkills, parseInputs } from './lib.mjs';

const DOMAINS = ['ctx', 'mkt', 'dev', 'atomic'];
const VERBS = ['capture', 'define', 'research', 'draft', 'write', 'review', 'score', 'scan', 'plan', 'summarize'];
const CORE = ['orchestrate']; // exempt from domain-verb-object naming
const NAME_RE = /^[a-z0-9]+(-[a-z0-9]+)*$/;
const SEMVER_RE = /^\d+\.\d+\.\d+$/;
const ID_RE = /^[a-z0-9]+(-[a-z0-9]+)*$/;

const errors = [];
const warnings = [];
const skills = loadSkills();
const producers = new Map();

for (const s of skills) {
  const err = (msg) => errors.push(`${s.dir}: ${msg}`);
  if (s.missing) { err('missing SKILL.md'); continue; }
  if (!s.fm) { err('no YAML frontmatter'); continue; }
  const { data, body } = s.fm;
  const meta = data.metadata || {};

  if (data.name !== s.dir) err(`name "${data.name}" must match folder "${s.dir}"`);
  if (!data.name || !NAME_RE.test(data.name) || data.name.length > 64) err('name must be 1-64 chars, lowercase, single hyphens');

  if (!CORE.includes(s.dir)) {
    const [domain, verb, ...rest] = s.dir.split('-');
    if (!DOMAINS.includes(domain)) err(`domain prefix "${domain}" not in ${DOMAINS.join('/')}`);
    if (!VERBS.includes(verb)) err(`verb "${verb}" not in allowed set`);
    if (rest.length === 0) err('name needs an object: <domain>-<verb>-<object>');
    if (meta.domain !== domain) err(`metadata.domain "${meta.domain}" must equal prefix "${domain}"`);
  }

  const desc = data.description || '';
  if (desc.length < 1 || desc.length > 500) err(`description is ${desc.length} chars (1-500)`);
  if (!/^When the user/.test(desc)) warnings.push(`${s.dir}: description should start with "When the user…"`);

  if (!SEMVER_RE.test(meta.version || '')) err('metadata.version must be x.y.z');

  const outputs = (meta.outputs || '').split(',').map((x) => x.trim()).filter(Boolean);
  if (outputs.length !== 1) err(`metadata.outputs must name exactly one artifact (got ${outputs.length})`);
  else if (!ID_RE.test(outputs[0])) err(`output id "${outputs[0]}" must be kebab-case`);
  else if (producers.has(outputs[0])) err(`output "${outputs[0]}" is already produced by ${producers.get(outputs[0])}`);
  else producers.set(outputs[0], s.dir);

  for (const inp of parseInputs(meta.inputs)) if (!inp.id) err(`bad input "${inp.raw}" (use "id (required|optional)")`);

  for (const section of ['## Output', '## Done when']) if (!body.includes(section)) err(`body missing "${section}" section`);
  const lines = body.split('\n').length;
  if (lines > 150) warnings.push(`${s.dir}: SKILL.md body is ${lines} lines; move detail to references/`);
}

// Every input must be produced by some skill (required -> error, optional -> warning).
for (const s of skills) {
  if (!s.fm) continue;
  for (const inp of parseInputs(s.fm.data.metadata?.inputs)) {
    if (!inp.id || producers.has(inp.id)) continue;
    (inp.required ? errors : warnings).push(`${s.dir}: input "${inp.id}" is not produced by any skill`);
  }
}

// Every skill needs at least one eval case: evals/<skill-name>-<scenario>/prompt.md
const evalsDir = join(ROOT, 'evals');
const cases = existsSync(evalsDir)
  ? readdirSync(evalsDir, { withFileTypes: true }).filter((d) => d.isDirectory() && d.name !== 'results').map((d) => d.name)
  : [];
for (const c of cases) {
  if (!existsSync(join(evalsDir, c, 'prompt.md')) && !existsSync(join(evalsDir, c, 'case.yaml'))) errors.push(`evals/${c}: no prompt.md or case.yaml`);
  const g = join(evalsDir, c, 'graders');
  if (!existsSync(g) || readdirSync(g).filter((f) => f.endsWith('.md')).length === 0) errors.push(`evals/${c}: needs at least one grader in graders/`);
}
for (const s of skills) {
  if (s.missing) continue;
  if (!cases.some((c) => c.startsWith(`${s.dir}-`))) errors.push(`${s.dir}: no eval case (add evals/${s.dir}-<scenario>/)`);
}

warnings.forEach((w) => console.warn(`warn  ${w}`));
errors.forEach((e) => console.error(`error ${e}`));
console.log(`\n${skills.length} skills, ${errors.length} errors, ${warnings.length} warnings`);
process.exit(errors.length ? 1 : 0);
