// Placeholder screenshots: the first phone frame of each prototype screen, dark, at 2x.
// Replace the PNGs in src/assets/screens with real screenshots once the app ships.
import { execFileSync } from 'node:child_process';
import { existsSync, mkdtempSync, readFileSync, rmSync, writeFileSync, copyFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join, resolve } from 'node:path';

const SCREENS = {
  home: 's02-home',
  results: 's04-results',
  compare: 's06-compare',
  cleanup: 's09-cleanup-result',
  trash: 's10-trash',
};

const BROWSERS = [
  process.env.CHROME,
  'C:/Program Files/Google/Chrome/Application/chrome.exe',
  'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe',
  '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',
  '/usr/bin/google-chrome',
  '/usr/bin/chromium',
].filter(Boolean);

const browser = BROWSERS.find(existsSync);
if (!browser) throw new Error('No Chrome or Edge found; set CHROME to its path.');

const prototype = resolve('../../docs/design/prototype');
const out = resolve('src/assets/screens');
const work = mkdtempSync(join(tmpdir(), 'keepsift-screens-'));
copyFileSync(join(prototype, 'styles.css'), join(work, 'styles.css'));

const ONLY_FIRST_PHONE = `<style>
:root{color-scheme:dark}
body{background:#121318}
.page{padding:0}
.page>h1,.page>p,figcaption,figure~figure{display:none}
.phone{border-radius:0}
</style></head>`;

try {
  for (const [name, file] of Object.entries(SCREENS)) {
    const html = readFileSync(join(prototype, `${file}.html`), 'utf8').replace('</head>', ONLY_FIRST_PHONE);
    const page = join(work, `${file}.html`);
    writeFileSync(page, html);
    execFileSync(browser, [
      '--headless=new',
      '--disable-gpu',
      '--hide-scrollbars',
      '--force-device-scale-factor=2',
      '--window-size=390,844',
      `--screenshot=${join(out, `${name}.png`)}`,
      `file:///${page.replaceAll('\\', '/')}`,
    ]);
    console.log(`${name}.png <- ${file}.html`);
  }
} finally {
  rmSync(work, { recursive: true, force: true });
}
