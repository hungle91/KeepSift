import { test } from 'node:test';
import assert from 'node:assert/strict';
import { LANGUAGES, resolveLang } from '../assets/js/languages.js';

test('lists the 20 app languages, English first', () => {
  assert.equal(LANGUAGES.length, 20);
  assert.equal(LANGUAGES[0].code, 'en');
  assert.equal(new Set(LANGUAGES.map((l) => l.code)).size, 20);
});

test('missing or unknown values fall back to English', () => {
  for (const raw of [null, undefined, '', 'xx', 'klingon', '../en', 'e']) {
    assert.equal(resolveLang(raw), 'en', String(raw));
  }
});

test('codes from the table match exactly, any case, - or _', () => {
  assert.equal(resolveLang('vi'), 'vi');
  assert.equal(resolveLang('VI'), 'vi');
  assert.equal(resolveLang('zh_TW'), 'zh_TW');
  assert.equal(resolveLang('zh-tw'), 'zh_TW');
  assert.equal(resolveLang('ar'), 'ar');
});

test('regional tags fall back to their language', () => {
  assert.equal(resolveLang('pt-BR'), 'pt');
  assert.equal(resolveLang('en_US'), 'en');
  assert.equal(resolveLang('es-419'), 'es');
});

test('Chinese picks the script', () => {
  assert.equal(resolveLang('zh_Hant_TW'), 'zh_TW');
  assert.equal(resolveLang('zh-Hant'), 'zh_TW');
  assert.equal(resolveLang('zh-HK'), 'zh_TW');
  assert.equal(resolveLang('zh-Hans'), 'zh');
  assert.equal(resolveLang('zh-CN'), 'zh');
  assert.equal(resolveLang('zh'), 'zh');
});

test('only Arabic is right-to-left', () => {
  assert.deepEqual(
    LANGUAGES.filter((l) => l.dir === 'rtl').map((l) => l.code),
    ['ar'],
  );
});
