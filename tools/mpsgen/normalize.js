// Semantic normalization of MPS files, so that a re-save by MPS (new index
// names, reordered registry/imports, CRLF, version bookkeeping in module
// descriptors) is not mistaken for a real edit.
//   .mps : node tree with concept/role names resolved, import indices resolved
//          to model refs, and children/props/refs in document order.
//   .msd/.mpl/.xml : whitespace-trimmed lines without languageVersions /
//          dependencyVersions blocks (MPS maintains those itself).
'use strict';

function normalizeMps(text) {
  const t = text.replace(/\r\n/g, '\n');
  const names = {};
  for (const m of t.matchAll(/<(?:concept|property|child|reference) id="([^"]+)" name="([^"]+)"[^>]*index="([^"]+)"/g)) names[m[3]] = m[2] + '#' + m[1];
  const imports = {};
  for (const m of t.matchAll(/<import index="([^"]+)" ref="([^"]+)"/g)) imports[m[1]] = m[2];
  const head = (t.match(/<model ref="([^"]+)"/) || [])[1] || '';
  const langs = [...t.matchAll(/<(use|devkit) ([^>]*?)\s*\/>/g)].map(m => m[1] + ' ' + m[2].replace(/ version="[^"]*"/, '')).sort();
  const body = t.slice(t.indexOf('</registry>') + 1);
  const out = [head, ...langs];
  for (const m of body.matchAll(/<(\/?)(node|property|ref)\b([^>]*?)(\/?)>/g)) {
    const [, close, tag, attrs] = m;
    if (close) { out.push('</' + tag + '>'); continue; }
    const a = {};
    for (const x of attrs.matchAll(/(\w+)="([^"]*)"/g)) a[x[1]] = x[2];
    if (tag === 'node') out.push(`<node ${names[a.concept] || a.concept} id=${a.id} role=${a.role ? names[a.role] || a.role : ''}${m[4] ? ' /' : ''}>`);
    else if (tag === 'property') out.push(`prop ${names[a.role] || a.role}=${a.value}`);
    else {
      const to = a.node ? 'local:' + a.node : a.to ? (imports[a.to.split(':')[0]] || a.to.split(':')[0]) + ':' + a.to.slice(a.to.indexOf(':') + 1) : '';
      out.push(`ref ${names[a.role] || a.role}->${to}`);
    }
  }
  return out.join('\n');
}

function normalizeDescriptor(text) {
  return text.replace(/\r\n/g, '\n')
    .replace(/<languageVersions>[\s\S]*?<\/languageVersions>|<languageVersions \/>/g, '')
    .replace(/<dependencyVersions>[\s\S]*?<\/dependencyVersions>|<dependencyVersions \/>/g, '')
    .replace(/ compileInMPS="[^"]*"/g, '')
    .replace(/<generators \/>|<sourcePath \/>|<accessoryModels \/>|<extendedLanguages \/>/g, '')
    .split('\n').map(l => l.trim()).filter(Boolean).join('\n');
}

function normalize(file, text) {
  return file.endsWith('.mps') ? normalizeMps(text) : normalizeDescriptor(text);
}

module.exports = { normalize, normalizeMps, normalizeDescriptor };

if (require.main === module) {
  // node normalize.js <fileA> <fileB> : exit 0 if semantically equal
  const fs = require('fs');
  const [a, b] = process.argv.slice(2);
  const na = normalize(a, fs.readFileSync(a, 'utf8')), nb = normalize(b, fs.readFileSync(b, 'utf8'));
  if (na === nb) { console.log('equal'); process.exit(0); }
  const la = na.split('\n'), lb = nb.split('\n');
  for (let i = 0; i < Math.max(la.length, lb.length); i++) if (la[i] !== lb[i]) { console.log(`differ at ${i}:\n- ${la[i]}\n+ ${lb[i]}`); break; }
  process.exit(1);
}
