// Hash of the reasoner sources (CRLF-normalized, so git autocrlf does not matter).
// Stored next to the jar by build-reasoner.js and checked by mps-generate.js.
'use strict';
const fs = require('fs');
const path = require('path');
const crypto = require('crypto');

const ROOT = path.resolve(__dirname, '..');
const HASH_FILE = path.join(ROOT, 'solutions', 'wvdl.reasoner', 'lib', 'wvdl-reasoner.jar.srchash');

function sourceHash() {
  const h = crypto.createHash('sha1');
  const files = [];
  const walk = d => fs.readdirSync(d, { withFileTypes: true }).forEach(e => {
    const p = path.join(d, e.name);
    if (e.isDirectory()) walk(p); else if (e.name.endsWith('.java')) files.push(p);
  });
  walk(path.join(ROOT, 'reasoner', 'src'));
  for (const f of files.sort()) {
    h.update(path.relative(ROOT, f).split(path.sep).join('/') + '\0');
    h.update(fs.readFileSync(f, 'utf8').replace(/\r\n/g, '\n') + '\0');
  }
  return h.digest('hex');
}

function checkMps(mps) {
  if (!fs.existsSync(path.join(mps, 'build.txt'))) {
    console.error(`No se encontró MPS en "${mps}". Instálalo o indica su carpeta con --mps "<ruta>" o la variable MPS_HOME.`);
    process.exit(3);
  }
}

module.exports = { sourceHash, HASH_FILE, checkMps };
