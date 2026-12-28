#!/usr/bin/env node
// Generates catalog.json: the machine-readable skill graph the orchestrator plans from.
import { writeFileSync } from 'node:fs';
import { join } from 'node:path';
import { ROOT, loadSkills, parseInputs } from './lib.mjs';

const skills = loadSkills()
  .filter((s) => s.fm)
  .map(({ dir, fm: { data } }) => ({
    name: dir,
    domain: data.metadata?.domain,
    version: data.metadata?.version,
    description: data.description,
    inputs: parseInputs(data.metadata?.inputs).map(({ id, required }) => ({ id, required })),
    output: (data.metadata?.outputs || '').trim(),
    live: (data.metadata?.live || '').trim(),
  }))
  .sort((a, b) => a.name.localeCompare(b.name));

const producers = Object.fromEntries(skills.map((s) => [s.output, s.name]));
const catalog = { generated: 'by scripts/build-catalog.mjs — do not edit', artifacts: producers, skills };
writeFileSync(join(ROOT, 'catalog.json'), JSON.stringify(catalog, null, 2) + '\n');
console.log(`catalog.json: ${skills.length} skills, ${Object.keys(producers).length} artifacts`);
