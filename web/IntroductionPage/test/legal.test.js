import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { renderLegal, legalSource } from '../tools/legal.mjs';
import { LANGUAGES } from '../assets/js/languages.js';

const sample = `# KeepSift Privacy Policy

**English** · [Tiếng Việt](vi.md) · [繁體中文](zh_Hant_TW.md)

Last updated: 8 December 2026

See the [Terms of Use](../terms-of-use/zh_Hant_TW.md) and [policy](../privacy-policy/vi.md).
Mail [us](mailto:support@xocami.com) or read [Google](https://policies.google.com/privacy).

| A | B |
|---|---|
| 1 | 2 |
`;

test('drops the language line and keeps the rest', () => {
  const { title, html } = renderLegal(sample, 'privacy');
  assert.equal(title, 'KeepSift Privacy Policy');
  assert.doesNotMatch(html, /vi\.md|<h1/);
  assert.match(html, /Last updated: 8 December 2026/);
  assert.match(html, /<table>/);
});

test('turns links between the documents into site links', () => {
  const { html } = renderLegal(sample, 'privacy');
  assert.match(html, /href="\/terms\/\?lang=zh_TW"/);
  assert.match(html, /href="\/privacy\/\?lang=vi"/);
  assert.match(html, /href="mailto:support@xocami.com"/);
  assert.match(html, /href="https:\/\/policies.google.com\/privacy" rel="noopener"/);
});

test('a translation keeps its intro and links its English version', () => {
  const vi = `# Chính sách

[English](en.md) · **Tiếng Việt** · [简体中文](zh.md) · [繁體中文](zh_Hant_TW.md)

Đây là bản dịch của [bản tiếng Anh](en.md). Bản tiếng Anh được ưu tiên.
`;
  const { html } = renderLegal(vi, 'privacy');
  assert.match(html, /Bản tiếng Anh được ưu tiên/);
  assert.match(html, /href="\/privacy\/\?lang=en"/);
  assert.doesNotMatch(html, /zh_TW|简体中文/);
});

test('every language has both documents, with no .md link left', () => {
  for (const doc of ['privacy', 'terms']) {
    for (const { code } of LANGUAGES) {
      const { title, html } = renderLegal(readFileSync(legalSource(doc, code), 'utf8'), doc);
      assert.ok(title, `${doc}/${code} title`);
      assert.doesNotMatch(html, /\.md"/, `${doc}/${code}`);
    }
  }
});
