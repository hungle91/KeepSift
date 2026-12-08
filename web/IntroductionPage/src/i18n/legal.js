import { resolve } from 'node:path';
import { Marked } from 'marked';
import { LANGUAGES } from './languages.js';

const FOLDERS = { privacy: 'privacy-policy', terms: 'terms-of-use' };
export const DOCS = Object.keys(FOLDERS);
const docOfFolder = (folder) => DOCS.find((d) => FOLDERS[d] === folder);

// The build bundles this module elsewhere, so paths start from the project root (npm runs there).
const LEGAL_DIR = resolve(process.cwd(), '../../docs/legal');

export const legalSource = (doc, code) =>
  resolve(LEGAL_DIR, FOLDERS[doc], `${LANGUAGES.find((l) => l.code === code).file}.md`);

const codeOfFile = (file) => LANGUAGES.find((l) => l.file === file)?.code ?? 'en';

// `../terms-of-use/vi.md` and, within one document, `en.md`.
function siteHref(href, doc) {
  const m = /^(?:\.\.\/(privacy-policy|terms-of-use)\/)?([A-Za-z_]+)\.md$/.exec(href);
  return m ? `/${m[1] ? docOfFolder(m[1]) : doc}?lang=${codeOfFile(m[2])}` : href;
}

const escapeAttr = (s) => s.replaceAll('&', '&amp;').replaceAll('"', '&quot;');

const markedFor = (doc) =>
  new Marked({
    renderer: {
      link({ href, tokens }) {
        const url = siteHref(href, doc);
        const rel = /^https?:/.test(url) ? ' rel="noopener"' : '';
        return `<a href="${escapeAttr(url)}"${rel}>${this.parser.parseInline(tokens)}</a>`;
      },
    },
  });

// The line of links to the other translations (the site has its own switcher);
// a translation's intro links its English version once, so it stays.
const isLanguageLine = (t) =>
  t.type === 'paragraph' && (t.raw.match(/\]\([A-Za-z_]+\.md\)/g) ?? []).length > 2;

/** Markdown of one legal document (`privacy` or `terms`) to its title and body HTML (no h1). */
export function renderLegal(markdown, doc) {
  const marked = markedFor(doc);
  const tokens = marked.lexer(markdown);
  const h1 = tokens.find((t) => t.type === 'heading' && t.depth === 1);
  const body = tokens.filter((t) => t !== h1 && !isLanguageLine(t));
  body.links = tokens.links;
  return { title: h1?.text ?? '', html: marked.parser(body) };
}
