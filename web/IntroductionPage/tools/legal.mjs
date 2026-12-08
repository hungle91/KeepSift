// docs/legal markdown to HTML. Covers what those files use: headings, paragraphs,
// flat lists, one table, bold and links.
import { fileURLToPath } from 'node:url';
import { LANGUAGES } from '../assets/js/languages.js';

const FOLDERS = { privacy: 'privacy-policy', terms: 'terms-of-use' };
export const DOCS = Object.keys(FOLDERS);
const docOfFolder = (folder) => DOCS.find((d) => FOLDERS[d] === folder);

const LEGAL_DIR = new URL('../../../docs/legal/', import.meta.url);

export const legalSource = (doc, code) =>
  fileURLToPath(new URL(`${FOLDERS[doc]}/${LANGUAGES.find((l) => l.code === code).file}.md`, LEGAL_DIR));

const codeOfFile = (file) => LANGUAGES.find((l) => l.file === file)?.code ?? 'en';

export const esc = (s) =>
  s.replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;').replaceAll('"', '&quot;');

// `../terms-of-use/vi.md` and, within one document, `en.md`.
function siteHref(href, doc) {
  const m = /^(?:\.\.\/(privacy-policy|terms-of-use)\/)?([A-Za-z_]+)\.md$/.exec(href);
  return m ? `/${m[1] ? docOfFolder(m[1]) : doc}/?lang=${codeOfFile(m[2])}` : href;
}

function inline(text, doc) {
  return esc(text)
    .replace(/\[([^\]]+)\]\(([^)\s]+)\)/g, (_, label, href) => {
      const url = siteHref(href, doc);
      const rel = /^https?:/.test(url) ? ' rel="noopener"' : '';
      return `<a href="${url}"${rel}>${label}</a>`;
    })
    .replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>');
}

const LIST = /^(?:([-*])|\d+[.)])\s+(.*)$/;
const cells = (row) => row.trim().replace(/^\||\|$/g, '').split('|').map((c) => c.trim());

// The line of links to the other translations (the site has its own switcher);
// a translation's intro links its English version once, so it stays.
const isLanguageLine = (text) => (text.match(/\]\([A-Za-z_]+\.md\)/g) ?? []).length > 2;

/** One legal document (`privacy` or `terms`) to its title and body HTML (no h1). */
export function renderLegal(markdown, doc) {
  const lines = markdown.split(/\r?\n/);
  const out = [];
  let title = '';
  for (let i = 0; i < lines.length; ) {
    const line = lines[i];
    let m;
    if (!line.trim()) {
      i++;
    } else if ((m = /^(#{1,6})\s+(.*)$/.exec(line))) {
      if (m[1].length === 1 && !title) title = m[2].trim();
      else out.push(`<h${m[1].length}>${inline(m[2], doc)}</h${m[1].length}>`);
      i++;
    } else if (line.trimStart().startsWith('|')) {
      const rows = [];
      while (i < lines.length && lines[i].trimStart().startsWith('|')) rows.push(cells(lines[i++]));
      const [head, , ...body] = rows;
      const tr = (row, tag) => `<tr>${row.map((c) => `<${tag}>${inline(c, doc)}</${tag}>`).join('')}</tr>`;
      out.push(`<table>\n<thead>${tr(head, 'th')}</thead>\n<tbody>\n${body.map((r) => tr(r, 'td')).join('\n')}\n</tbody>\n</table>`);
    } else if ((m = LIST.exec(line))) {
      const tag = m[1] ? 'ul' : 'ol';
      const items = [];
      while (i < lines.length && (m = LIST.exec(lines[i]))) {
        items.push(`<li>${inline(m[2], doc)}</li>`);
        i++;
      }
      out.push(`<${tag}>\n${items.join('\n')}\n</${tag}>`);
    } else {
      const para = [];
      while (i < lines.length && lines[i].trim() && !/^(#|\|)/.test(lines[i].trimStart()) && !LIST.exec(lines[i])) {
        para.push(lines[i++].trim());
      }
      const text = para.join(' ');
      if (!isLanguageLine(text)) out.push(`<p>${inline(text, doc)}</p>`);
    }
  }
  return { title, html: out.join('\n') + '\n' };
}
