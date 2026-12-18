// Download sources listed in meta/sources.json with resume + validation.
// Usage: node meta/download.mjs [filter]   (filter = kind like paper|industry|code, or comma-separated ids)
import fs from 'node:fs';
import path from 'node:path';
import { spawn } from 'node:child_process';
import { fileURLToPath } from 'node:url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const root = path.dirname(__dirname);
const sources = JSON.parse(fs.readFileSync(path.join(root, 'meta', 'sources.json'), 'utf8'));
const filterArg = process.argv[2] || '';
const filterSet = filterArg ? new Set(filterArg.split(',')) : null;
const list = sources.filter(s => !filterSet || filterSet.has(s.kind) || filterSet.has(s.id));

const UA = 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0 Safari/537.36';
const CONCURRENCY = Number(process.env.NMR_CONCURRENCY || 5);
const MAX_ATTEMPTS = Number(process.env.NMR_ATTEMPTS || 8);

const BAD_TITLE = /just a moment|attention required|access denied|403 forbidden|404 not found|too many requests|page not found|not found|cloudflare|error 403|error 404|forbidden|challenge/i;

function valid(file, type) {
  try {
    const st = fs.statSync(file);
    if (st.size < 500) return false;
    const fd = fs.openSync(file, 'r');
    try {
      if (type === 'pdf') {
        const head = Buffer.alloc(8);
        fs.readSync(fd, head, 0, 8, 0);
        const tailSize = Math.min(2048, st.size);
        const tail = Buffer.alloc(tailSize);
        fs.readSync(fd, tail, 0, tailSize, st.size - tailSize);
        return head.toString('latin1').startsWith('%PDF') && tail.toString('latin1').includes('%%EOF');
      }
      if (type === 'zip') {
        const head = Buffer.alloc(4);
        fs.readSync(fd, head, 0, 4, 0);
        return head[0] === 0x50 && head[1] === 0x4b;
      }
      const n = Math.min(8192, st.size);
      const head = Buffer.alloc(n);
      fs.readSync(fd, head, 0, n, 0);
      const s = head.toString('utf8');
      const low = s.toLowerCase();
      if (!(low.includes('<html') || low.includes('<!doctype') || low.includes('<head'))) return false;
      const tm = s.match(/<title[^>]*>([\s\S]*?)<\/title>/i);
      const title = tm ? tm[1].replace(/\s+/g, ' ').trim() : '';
      if (title && BAD_TITLE.test(title)) return false;
      if (/enable javascript and cookies to continue|cf-chl-|challenge-platform|checking your browser/i.test(s)) return false;
      return true;
    } finally {
      fs.closeSync(fd);
    }
  } catch {
    return false;
  }
}

function runCurl(url, dest, maxTimeSec) {
  return new Promise(resolve => {
    const args = ['-sS', '-L', '--retry', '2', '--retry-delay', '2', '--max-time', String(maxTimeSec), '-A', UA, '-w', '%{http_code}|%{size_download}', '-o', dest];
    try {
      if (fs.existsSync(dest) && fs.statSync(dest).size > 0) args.push('-C', '-');
    } catch {}
    args.push(url);
    const p = spawn('curl.exe', args, { windowsHide: true });
    let out = '', err = '';
    p.stdout.on('data', d => (out += d));
    p.stderr.on('data', d => (err += d));
    p.on('error', e => resolve({ code: -1, out: '', err: String(e), size: 0 }));
    p.on('close', code => {
      const parts = out.trim().split('|');
      const http = parts.length >= 2 ? Number(parts[parts.length - 2]) : 0;
      const size = parts.length >= 1 ? Number(parts[parts.length - 1]) : 0;
      resolve({ code, http, size, err: err.trim() });
    });
  });
}

const sleep = ms => new Promise(r => setTimeout(r, ms));
const startedAt = Date.now();
const results = [];

async function processEntry(entry) {
  // Already valid?
  for (const c of entry.candidates) {
    const dest = path.join(root, c.file);
    if (valid(dest, c.type)) {
      return { id: entry.id, kind: entry.kind, ok: true, file: c.file, note: 'already-present' };
    }
  }
  const notes = [];
  for (const c of entry.candidates) {
    const dest = path.join(root, c.file);
    fs.mkdirSync(path.dirname(dest), { recursive: true });
    // If an existing file is clearly not resumable (e.g. HTML block page for a PDF target), remove it.
    try {
      if (fs.existsSync(dest)) {
        const st = fs.statSync(dest);
        const fd = fs.openSync(dest, 'r');
        const h = Buffer.alloc(5);
        fs.readSync(fd, h, 0, Math.min(5, st.size), 0);
        fs.closeSync(fd);
        const s = h.toString('latin1');
        const looksLikePdf = s.startsWith('%PDF');
        if (c.type === 'pdf' && !looksLikePdf) fs.rmSync(dest, { force: true });
        if (c.type === 'html' && s.startsWith('%PDF')) fs.rmSync(dest, { force: true });
        if (c.type === 'zip' && !(s[0] === 'P' && s[1] === 'K')) fs.rmSync(dest, { force: true });
      }
    } catch {}
    for (let attempt = 1; attempt <= MAX_ATTEMPTS; attempt++) {
      const t0 = Date.now();
      const r = await runCurl(c.url, dest, Number(process.env.NMR_MAXTIME || 480));
      const dt = ((Date.now() - t0) / 1000).toFixed(1);
      const ok = valid(dest, c.type);
      const sizeNow = fs.existsSync(dest) ? fs.statSync(dest).size : 0;
      const msg = `${new Date().toISOString().slice(11, 19)} ${entry.id} [${c.type}] try ${attempt} http=${r.http} curl=${r.code} dl=${r.size} file=${sizeNow} ${dt}s ${ok ? 'OK' : ''}`;
      console.log(msg);
      notes.push(msg);
      if (ok) return { id: entry.id, kind: entry.kind, ok: true, file: c.file, note: `downloaded in attempt ${attempt}` };
      // Hard HTTP failures: no point retrying this URL.
      if ([400, 401, 403, 404, 410, 451].includes(r.http)) break;
      if (r.code !== 0 && r.http === 0) break; // curl error not network? still try next attempt for 0/28/56 etc.
      await sleep(1500);
    }
    // leave partial for possible later resume, but rename so it is not mistaken for final? keep as is
  }
  return { id: entry.id, kind: entry.kind, ok: false, file: '', note: notes.slice(-3).join(' || ') };
}

let next = 0;
async function worker() {
  for (;;) {
    const i = next++;
    if (i >= list.length) return;
    const entry = list[i];
    let res;
    try {
      res = await processEntry(entry);
    } catch (e) {
      res = { id: entry.id, kind: entry.kind, ok: false, file: '', note: String(e) };
    }
    results.push(res);
  }
}

await Promise.all(Array.from({ length: Math.min(CONCURRENCY, list.length) }, () => worker()));
results.sort((a, b) => a.id.localeCompare(b.id));
fs.writeFileSync(path.join(root, 'meta', 'download-results.json'), JSON.stringify(results, null, 2));
const ok = results.filter(r => r.ok).length;
console.log(`\nDONE ${ok}/${results.length} ok in ${((Date.now() - startedAt) / 1000).toFixed(0)}s`);
for (const r of results) console.log(`${r.ok ? 'OK  ' : 'FAIL'} ${r.kind.padEnd(8)} ${r.id.padEnd(24)} ${r.file}`);
