#!/usr/bin/env node
/**
 * Dependency-free checks for the static portfolio.
 * These checks run locally and in GitHub Actions without AWS credentials.
 */
import { readFileSync, existsSync } from 'node:fs';
import { resolve, dirname } from 'node:path';

const html = readFileSync('index.html', 'utf8');
const css = readFileSync('styles.css', 'utf8');
const issues = [];

const ids = [...html.matchAll(/\bid="([^"]+)"/g)].map((match) => match[1]);
for (const id of new Set(ids)) {
  if (ids.filter((candidate) => candidate === id).length > 1) {
    issues.push(`Duplicate HTML id: ${id}`);
  }
}

const links = [...html.matchAll(/\bhref="([^"]+)"/g)].map((match) => match[1]);
for (const href of links) {
  if (href.startsWith('#') && !ids.includes(href.slice(1))) {
    issues.push(`Broken navigation anchor: ${href}`);
  }
  if (href.startsWith('javascript:')) {
    issues.push(`Unsafe link: ${href}`);
  }
  if (/^(https?:)?\/\//i.test(href) || href.startsWith('#') || href.startsWith('mailto:')) continue;
  const localPath = href.split('#')[0].split('?')[0];
  if (localPath && !existsSync(resolve(localPath))) {
    issues.push(`Missing linked local file: ${localPath}`);
  }
}

for (const anchor of html.matchAll(/<a\b([^>]+)>/g)) {
  const attrs = anchor[1];
  if (/target="_blank"/.test(attrs) && !/rel="[^"]*\bnoopener\b[^"]*"/.test(attrs)) {
    issues.push('External new-tab link is missing rel="noopener"');
  }
}

for (const section of ['projects', 'experience', 'skills', 'about', 'contact']) {
  if (!ids.includes(section)) issues.push(`Missing important section: ${section}`);
}
if (!html.includes('name="description"')) issues.push('Missing page description');
if (!html.includes('<meta name="viewport"')) issues.push('Missing responsive viewport');
if (!css.includes('@media')) issues.push('Missing responsive CSS rules');
if (!html.includes('Partially validated')) issues.push('Missing lab validation disclosure');

if (issues.length) {
  console.error(`Static site checks failed (${issues.length}):\n- ${issues.join('\n- ')}`);
  process.exitCode = 1;
} else {
  console.log(`Static site checks passed: ${ids.length} IDs, ${links.length} links, 5 main sections.`);
}
