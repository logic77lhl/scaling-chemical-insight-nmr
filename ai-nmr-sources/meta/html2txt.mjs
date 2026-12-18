// Convert saved HTML articles to clean plain text.
// Usage: node meta/html2txt.mjs
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const root = path.dirname(__dirname);

function stripHtml(html) {
  let s = html.replace(/<script[\s\S]*?<\/script>/gi, ' ')
              .replace(/<style[\s\S]*?<\/style>/gi, ' ')
              .replace(/<noscript[\s\S]*?<\/noscript>/gi, ' ')
              .replace(/<svg[\s\S]*?<\/svg>/gi, ' ')
              .replace(/<!--[\s\S]*?-->/g, ' ');
  const title = (s.match(/<title[^>]*>([\s\S]*?)<\/title>/i) || [])[1] || '';
  s = s.replace(/<(br|\/p|\/div|\/h[1-6]|\/li|\/tr)[^>]*>/gi, '\n')
       .replace(/<[^>]+>/g, ' ');
  const ents = { '&amp;':'&','&lt;':'<','&gt;':'>','&quot;':'"','&#39;':"'",'&nbsp;':' ',
                 '&mdash;':'—','&ndash;':'–','&rsquo;':'’','&ldquo;':'“','&rdquo;':'”',
                 '&copy;':'©','&reg;':'®','&deg;':'°','&times;':'×','&hellip;':'…' };
  s = s.replace(/&(#x?[0-9a-f]+|[a-z]+);/gi, (m, e) => {
    if (ents[e]) return ents[e];
    if (/^#x/i.test(e)) return String.fromCodePoint(parseInt(e.slice(2), 16));
    if (/^#\d/.test(e)) return String.fromCodePoint(parseInt(e.slice(1), 10));
    return m;
  });
  const lines = s.split('\n').map(l => l.replace(/[ \t]+/g, ' ').trim()).filter(l => l.length > 1);
  // Drop recurring boilerplate lines
  const out = lines.filter(l => !/^(cookie|privacy|terms of use|all rights reserved|© \d{4}|javascript is|please enable)/i.test(l));
  return (title.trim() ? title.trim() + '\n\n' : '') + out.join('\n');
}

let n = 0;
for (const dir of ['industry', 'papers']) {
  const full = path.join(root, dir);
  if (!fs.existsSync(full)) continue;
  for (const f of fs.readdirSync(full)) {
    if (!/\.html?$/i.test(f)) continue;
    const src = path.join(full, f);
    const txt = stripHtml(fs.readFileSync(src, 'utf8'));
    if (txt.length < 200) continue;
    fs.writeFileSync(src.replace(/\.html?$/i, '.txt'), txt);
    n++;
  }
}
console.log(`wrote ${n} .txt files`);
