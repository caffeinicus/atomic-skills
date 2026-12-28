// Zero-dependency helpers: load skills and parse the small YAML subset our frontmatter uses.
import { readdirSync, readFileSync, existsSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';

export const ROOT = join(dirname(fileURLToPath(import.meta.url)), '..');
export const SKILLS_DIR = join(ROOT, 'skills');

const unquote = (v) => {
  v = v.trim();
  if ((v.startsWith('"') && v.endsWith('"')) || (v.startsWith("'") && v.endsWith("'"))) return v.slice(1, -1);
  return v;
};

export function parseFrontmatter(text) {
  const m = text.match(/^---\n([\s\S]*?)\n---\n?([\s\S]*)$/);
  if (!m) return null;
  const data = {};
  let parent = null;
  for (const line of m[1].split('\n')) {
    if (!line.trim() || line.trim().startsWith('#')) continue;
    const nested = line.match(/^\s{2,}([\w-]+):\s*(.*)$/);
    const top = line.match(/^([\w-]+):\s*(.*)$/);
    if (nested && parent) data[parent][nested[1]] = unquote(nested[2]);
    else if (top) {
      if (top[2].trim() === '') { data[top[1]] = {}; parent = top[1]; }
      else { data[top[1]] = unquote(top[2]); parent = null; }
    }
  }
  return { data, body: m[2] };
}

// "icp (required), product (optional)" -> [{id:'icp', required:true}, ...]
export function parseInputs(s) {
  if (!s || !s.trim()) return [];
  return s.split(',').map((part) => {
    const mm = part.trim().match(/^([a-z0-9-]+)(?:\s*\((required|optional)\))?$/);
    return mm ? { id: mm[1], required: mm[2] !== 'optional', raw: part.trim() } : { id: null, raw: part.trim() };
  });
}

export function loadSkills() {
  return readdirSync(SKILLS_DIR, { withFileTypes: true })
    .filter((d) => d.isDirectory())
    .map((d) => {
      const file = join(SKILLS_DIR, d.name, 'SKILL.md');
      if (!existsSync(file)) return { dir: d.name, file, missing: true };
      const fm = parseFrontmatter(readFileSync(file, 'utf8'));
      return { dir: d.name, file, fm };
    });
}
