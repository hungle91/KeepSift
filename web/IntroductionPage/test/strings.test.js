import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { LANGUAGES } from '../src/i18n/languages.js';

const read = (code) => JSON.parse(readFileSync(new URL(`../src/i18n/strings/${code}.json`, import.meta.url), 'utf8'));
const en = read('en');

test('every language has the English keys, each with text', () => {
  for (const { code } of LANGUAGES) {
    const strings = read(code);
    assert.deepEqual(Object.keys(strings).sort(), Object.keys(en).sort(), code);
    for (const [key, value] of Object.entries(strings)) {
      assert.ok(typeof value === 'string' && value.trim(), `${code} ${key}`);
    }
  }
});

test('KeepSift, Xocami Studio and Google Play stay untranslated', () => {
  for (const { code } of LANGUAGES) {
    const strings = read(code);
    for (const [key, value] of Object.entries(en)) {
      for (const name of ['KeepSift', 'Xocami Studio', 'Google Play']) {
        if (value.includes(name)) assert.ok(strings[key].includes(name), `${code} ${key} keeps ${name}`);
      }
    }
  }
});
