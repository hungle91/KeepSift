import { DEFAULT_LANG, languageOf, resolveLang } from '../i18n/languages.js';

const root = document.documentElement;
const selects = [...document.querySelectorAll('.lang-select')];
const legal = document.querySelector('[data-legal]');
let seq = 0;

function applyStrings(strings) {
  for (const el of document.querySelectorAll('[data-i18n]')) {
    const text = strings[el.dataset.i18n];
    if (text) el.textContent = text;
  }
  for (const el of document.querySelectorAll('[data-i18n-attr]')) {
    for (const pair of el.dataset.i18nAttr.split(';')) {
      const [attr, key] = pair.split(':');
      if (strings[key]) el.setAttribute(attr, strings[key]);
    }
  }
}

function applyLegal({ title, html }) {
  legal.innerHTML = html;
  document.querySelector('[data-legal-title]').textContent = title;
  document.title = `${title} – KeepSift`;
}

function withLang(url, code) {
  if (code === DEFAULT_LANG) url.searchParams.delete('lang');
  else url.searchParams.set('lang', code);
  return url;
}

function linkLang(code) {
  for (const a of document.querySelectorAll('a[data-local]')) {
    const url = withLang(new URL(a.getAttribute('href'), location.href), code);
    a.setAttribute('href', url.pathname + url.search + url.hash);
  }
}

const getJson = (path) =>
  fetch(path).then((r) => (r.ok ? r.json() : Promise.reject(new Error(`${path}: ${r.status}`))));

async function show(code) {
  const id = ++seq;
  try {
    const [strings, doc] = await Promise.all([
      getJson(`/i18n/${code}.json`),
      legal ? getJson(`/legal/${legal.dataset.legal}/${code}.json`) : null,
    ]);
    if (id !== seq) return;
    const lang = languageOf(code);
    root.lang = lang.html;
    root.dir = lang.dir;
    applyStrings(strings);
    if (doc) applyLegal(doc);
    linkLang(code);
    for (const s of selects) s.value = code;
  } catch (e) {
    console.error(e);
  } finally {
    if (id === seq) root.classList.remove('i18n-wait');
  }
}

for (const select of selects) select.addEventListener('change', () => {
  const code = resolveLang(select.value);
  history.replaceState(null, '', withLang(new URL(location.href), code));
  show(code);
});

const initial = resolveLang(new URLSearchParams(location.search).get('lang'));
// The head script waits on any lang not starting with "en", even one that resolves to English.
if (initial !== DEFAULT_LANG) show(initial);
else root.classList.remove('i18n-wait');
