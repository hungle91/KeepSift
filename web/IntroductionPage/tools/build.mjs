// Writes the pages, legal fragments, sitemap.xml and robots.txt from src/, i18n/en.json
// and docs/legal. Run after changing any of them: node tools/build.mjs
import { mkdirSync, readFileSync, writeFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { LANGUAGES } from '../assets/js/languages.js';
import { DOCS, esc, legalSource, renderLegal } from './legal.mjs';

export const SITE = 'https://keepsift.xocami.com';
// Turn on once the listing is public; until then the CTA reads "Coming soon".
const PLAY_LIVE = false;
const PLAY_URL = 'https://play.google.com/store/apps/details?id=com.xocami.keepsift';
const SUPPORT_EMAIL = 'support@xocami.com';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const read = (path) => readFileSync(join(root, path), 'utf8');
const en = JSON.parse(read('i18n/en.json'));

const t = (key) => {
  if (!(key in en)) throw new Error(`i18n/en.json has no ${key}`);
  return esc(en[key]);
};

/** English text into every `data-i18n` element and `data-i18n-attr` attribute. */
export function fill(html) {
  return html
    .replace(/(<([a-z0-9]+)\b[^>]*\bdata-i18n="([\w.]+)"[^>]*>)[^<]*(<\/\2>)/g, (_, open, _tag, key, close) => open + t(key) + close)
    .replace(/<[a-z][^>]*\bdata-i18n-attr="([^"]+)"[^>]*>/g, (tag, pairs) => {
      for (const pair of pairs.split(';')) {
        const [attr, key] = pair.split(':');
        const value = new RegExp(`\\s${attr}="[^"]*"`);
        tag = value.test(tag)
          ? tag.replace(value, ` ${attr}="${t(key)}"`)
          : tag.replace(/^<[a-z0-9]+/, (name) => `${name} ${attr}="${t(key)}"`);
      }
      return tag;
    });
}

const ICON = {
  globe: 'M11.99 2C6.47 2 2 6.48 2 12s4.47 10 9.99 10C17.52 22 22 17.52 22 12S17.52 2 11.99 2zm6.93 6h-2.95a15.65 15.65 0 00-1.38-3.56A8.03 8.03 0 0118.92 8zM12 4.04c.83 1.2 1.48 2.53 1.91 3.96h-3.82c.43-1.43 1.08-2.76 1.91-3.96zM4.26 14C4.1 13.36 4 12.69 4 12s.1-1.36.26-2h3.38c-.08.66-.14 1.32-.14 2s.06 1.34.14 2H4.26zm.82 2h2.95c.32 1.25.78 2.45 1.38 3.56A7.987 7.987 0 015.08 16zm2.95-8H5.08a7.987 7.987 0 014.33-3.56A15.65 15.65 0 008.03 8zM12 19.96c-.83-1.2-1.48-2.53-1.91-3.96h3.82c-.43 1.43-1.08 2.76-1.91 3.96zM14.34 14H9.66c-.09-.66-.16-1.32-.16-2s.07-1.35.16-2h4.68c.09.65.16 1.32.16 2s-.07 1.34-.16 2zm.25 5.56c.6-1.11 1.06-2.31 1.38-3.56h2.95a8.03 8.03 0 01-4.33 3.56zM16.36 14c.08-.66.14-1.32.14-2s-.06-1.34-.14-2h3.38c.16.64.26 1.31.26 2s-.1 1.36-.26 2h-3.38z',
  download: 'M5 20h14v-2H5v2zM19 9h-4V3H9v6H5l7 7 7-7z',
};
const svg = (path) => `<svg viewBox="0 0 24 24" aria-hidden="true"><path d="${path}"/></svg>`;

const langSelect = `<label class="lang">
        ${svg(ICON.globe)}
        <span class="sr-only" data-i18n="nav.language"></span>
        <select class="lang-select">
${LANGUAGES.map((l) => `          <option value="${l.code}" lang="${l.html}" dir="${l.dir}">${l.native}</option>`).join('\n')}
        </select>
      </label>`;

const cta = (PLAY_LIVE
  ? `<a class="cta" href="${PLAY_URL}" rel="noopener">${svg(ICON.download)}<span data-i18n="cta.play"></span></a>`
  : `<p class="cta cta-soon">${svg(ICON.download)}<span data-i18n="cta.soon"></span></p>`) +
  '\n          <p class="cta-note" data-i18n="cta.platform"></p>';

const langWall = LANGUAGES.map((l) => `<li lang="${l.html}" dir="${l.dir}">${l.native}</li>`).join('');

function page({ path, title, body }) {
  const html = read('src/layout.html')
    .replace('{{TITLE}}', title ? `<title>${esc(title)}</title>` : '<title data-i18n="meta.title"></title>')
    .replace('{{OG_TITLE}}', esc(title ?? en['meta.title']))
    .replaceAll('{{URL}}', `${SITE}${path}`)
    .replaceAll('{{LANG_SELECT}}', langSelect)
    .replaceAll('{{SUPPORT_EMAIL}}', SUPPORT_EMAIL)
    .replace('{{BODY}}', body);
  return fill(html);
}

/** Every generated file, by its path in the site. */
export function buildSite() {
  const files = new Map();
  files.set('index.html', page({
    path: '/',
    body: read('src/index.html').replaceAll('{{CTA}}', cta).replace('{{LANG_WALL}}', langWall),
  }));
  for (const doc of DOCS) {
    for (const { code } of LANGUAGES) {
      const rendered = renderLegal(readFileSync(legalSource(doc, code), 'utf8'), doc);
      files.set(`legal/${doc}/${code}.json`, JSON.stringify(rendered) + '\n');
      if (code !== 'en') continue;
      files.set(`${doc}/index.html`, page({
        path: `/${doc}/`,
        title: `${rendered.title} – KeepSift`,
        body: read('src/legal.html')
          .replace('{{DOC}}', doc)
          .replace('{{LEGAL_TITLE}}', esc(rendered.title))
          .replace('{{LEGAL_HTML}}', rendered.html.trimEnd()),
      }));
    }
  }
  files.set('404.html', page({ path: '/404', body: read('src/404.html') }));
  files.set('sitemap.xml', `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
${['/', '/privacy/', '/terms/'].map((p) => `  <url><loc>${SITE}${p}</loc></url>`).join('\n')}
</urlset>
`);
  files.set('robots.txt', `User-agent: *\nAllow: /\nSitemap: ${SITE}/sitemap.xml\n`);
  return files;
}

if (process.argv[1] === fileURLToPath(import.meta.url)) {
  const files = buildSite();
  for (const [path, content] of files) {
    mkdirSync(dirname(join(root, path)), { recursive: true });
    writeFileSync(join(root, path), content);
  }
  console.log(`wrote ${files.size} files`);
}
