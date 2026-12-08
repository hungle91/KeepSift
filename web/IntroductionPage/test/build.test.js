import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { buildSite, fill } from '../tools/build.mjs';

test('generated files match their sources; run node tools/build.mjs and commit', () => {
  for (const [path, content] of buildSite()) {
    const committed = readFileSync(new URL(`../${path}`, import.meta.url), 'utf8').replaceAll('\r\n', '\n');
    assert.equal(committed, content, path);
  }
});

test('fill puts English text and attributes in place', () => {
  const html = fill('<h2 class="x" data-i18n="how.title"></h2><img src="a.webp" alt="" data-i18n-attr="alt:screens.home"><section data-i18n-attr="aria-label:ruler.label">');
  assert.match(html, /<h2 class="x" data-i18n="how.title">Four steps\. No surprises\.<\/h2>/);
  assert.match(html, /alt="KeepSift home screen/);
  assert.match(html, /<section aria-label="An example phone/);
});

test('no English text is left empty', () => {
  for (const [path, content] of buildSite()) {
    if (!path.endsWith('.html')) continue;
    assert.doesNotMatch(content, /data-i18n="[\w.]+"[^>]*><\//, path);
    assert.doesNotMatch(content, /\{\{\w+\}\}/, path);
  }
});
