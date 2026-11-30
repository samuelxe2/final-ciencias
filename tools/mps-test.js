// Runs the jetbrains.mps.lang.test tests of solutions/wvdl.tests headlessly
// (ant <launchtests>). Generate first with: node tools/mps-generate.js
// Usage: node tools/mps-test.js [--mps <MPS home>]
'use strict';
const fs = require('fs');
const path = require('path');
const { spawnSync } = require('child_process');

const ROOT = path.resolve(__dirname, '..');
const args = process.argv.slice(2);
const iMps = args.indexOf('--mps');
const MPS = iMps >= 0 ? args[iMps + 1] : (process.env.MPS_HOME || 'C:/Program Files/JetBrains/MPS 2026.2');
const fwd = p => p.split(path.sep).join('/');
const R = fwd(ROOT), SYS = fwd(path.join(ROOT, 'build', 'mps', 'system'));
const REPORTS = path.join(ROOT, 'build', 'test-reports');
fs.rmSync(REPORTS, { recursive: true, force: true }); // nunca leer reportes de una corrida anterior

const xml = `<project name="wvdl-test" default="test">
  <property name="mps_home" location="${fwd(MPS)}"/>
  <property name="mps.home" location="\${mps_home}"/>
  <property name="artifacts.mps" location="\${mps_home}"/>
  <property name="mpsTestingPluginHome" location="\${mps_home}/plugins/mps-testing"/>
  <path id="p"><pathelement location="\${mps_home}/lib/ant/lib/ant-mps.jar"/><pathelement location="\${mps_home}/lib/util-8.jar"/></path>
  <taskdef resource="jetbrains/mps/build/ant/antlib.xml" classpathref="p"/>
  <property name="launchtests.testReportsDir" location="${fwd(REPORTS)}"/>
  <target name="test">
    <launchtests haltOnFailure="false" failOnError="false">
      <project path="${R}"/>
      <testmodules><file file="${R}/solutions/wvdl.tests/wvdl.tests.msd"/></testmodules>
      <jvmargs>
        <arg value="-ea"/><arg value="-Xmx2048m"/>
        <arg value="-Didea.system.path=${SYS}/system"/><arg value="-Didea.config.path=${SYS}/config"/><arg value="-Didea.log.path=${SYS}/log"/>
      </jvmargs>
      <macro name="mps_home" path="\${mps_home}"/>
    </launchtests>
  </target>
</project>
`;
const work = path.join(ROOT, 'build', 'mps');
fs.mkdirSync(work, { recursive: true });
fs.writeFileSync(path.join(work, 'test.xml'), xml);
const java = path.join(MPS, 'jbr', 'bin', process.platform === 'win32' ? 'java.exe' : 'java');
const r = spawnSync(java, ['-cp', path.join(MPS, 'lib', 'ant', 'lib', 'ant-launcher.jar'), 'org.apache.tools.ant.launch.Launcher',
  '-lib', path.join(MPS, 'lib', 'util-8.jar'), '-f', path.join(work, 'test.xml')], { encoding: 'utf8', maxBuffer: 1 << 28 });
const log = (r.stdout || '') + (r.stderr || '');
fs.writeFileSync(path.join(work, 'test.log'), log);

// Pruebas esperadas: los @Test de las clases generadas en test_gen
let expected = 0;
const genDir = path.join(ROOT, 'solutions', 'wvdl.tests', 'test_gen');
const walk = d => fs.existsSync(d) && fs.readdirSync(d, { withFileTypes: true }).forEach(e => {
  const p = path.join(d, e.name);
  if (e.isDirectory()) walk(p);
  else if (e.name.endsWith('_Test.java')) expected += (fs.readFileSync(p, 'utf8').match(/@Test/g) || []).length;
});
walk(genDir);

// Pruebas ejecutadas: SOLO lo que dicen los reportes JUnit (no se infiere éxito del log)
const sum = { tests: 0, failures: 0, errors: 0, skipped: 0 };
const failed = [];
const xmls = fs.existsSync(REPORTS) ? fs.readdirSync(REPORTS).filter(n => n.endsWith('.xml')) : [];
for (const n of xmls) {
  const x = fs.readFileSync(path.join(REPORTS, n), 'utf8');
  const suite = x.match(/<testsuite\b[^>]*>/);
  if (!suite) continue;
  const attrs = Object.fromEntries([...suite[0].matchAll(/(\w+)="([^"]*)"/g)].map(a => [a[1], a[2]]));
  for (const k of Object.keys(sum)) sum[k] += Number(attrs[k] || 0);
  for (const m of x.matchAll(/<testcase\b[^>]*name="([^"]*)"[^>]*classname="([^"]*)"[^>]*>([\s\S]*?)<\/testcase>/g))
    if (/<(failure|error)\b/.test(m[3])) failed.push(m[2].split(".").pop() + "." + m[1] + ": " + (m[3].match(/message="([^"]*)"/) || [, ""])[1].slice(0, 250));
}
failed.forEach(l => console.log('FALLO ' + l));
const problems = [];
if (!xmls.length) problems.push('no se generaron reportes JUnit (el lanzador falló antes de ejecutar pruebas)');
if (sum.tests < expected) problems.push(`se ejecutaron ${sum.tests} de ${expected} pruebas generadas`);
if (sum.failures + sum.errors > 0) problems.push(`${sum.failures} fallos y ${sum.errors} errores`);
if (expected === 0) problems.push('no hay pruebas generadas: ejecuta antes node tools/mps-generate.js');
console.log(`\nejecutadas ${sum.tests}, fallidas ${sum.failures + sum.errors}, omitidas ${sum.skipped} (esperadas ${expected}); log: build/mps/test.log`);
if (problems.length) { console.log('RESULTADO: FALLA — ' + problems.join('; ')); process.exit(1); }
console.log(`RESULTADO: ${sum.tests}/${expected} pruebas lang.test OK`);
