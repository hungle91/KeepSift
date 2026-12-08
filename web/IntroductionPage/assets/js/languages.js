// Shared by the build and the browser script, so plain JS without imports.
// `file` is the name used by docs/legal and the app's ARB files.
export const LANGUAGES = [
  { code: 'en', native: 'English', html: 'en', file: 'en' },
  { code: 'vi', native: 'Tiếng Việt', html: 'vi', file: 'vi' },
  { code: 'zh', native: '简体中文', html: 'zh-Hans', file: 'zh' },
  { code: 'zh_TW', native: '繁體中文', html: 'zh-Hant-TW', file: 'zh_Hant_TW' },
  { code: 'ja', native: '日本語', html: 'ja', file: 'ja' },
  { code: 'ko', native: '한국어', html: 'ko', file: 'ko' },
  { code: 'es', native: 'Español', html: 'es', file: 'es' },
  { code: 'fr', native: 'Français', html: 'fr', file: 'fr' },
  { code: 'de', native: 'Deutsch', html: 'de', file: 'de' },
  { code: 'pt', native: 'Português', html: 'pt', file: 'pt' },
  { code: 'ru', native: 'Русский', html: 'ru', file: 'ru' },
  { code: 'ar', native: 'العربية', html: 'ar', file: 'ar', dir: 'rtl' },
  { code: 'hi', native: 'हिन्दी', html: 'hi', file: 'hi' },
  { code: 'id', native: 'Bahasa Indonesia', html: 'id', file: 'id' },
  { code: 'th', native: 'ไทย', html: 'th', file: 'th' },
  { code: 'ms', native: 'Bahasa Melayu', html: 'ms', file: 'ms' },
  { code: 'it', native: 'Italiano', html: 'it', file: 'it' },
  { code: 'tr', native: 'Türkçe', html: 'tr', file: 'tr' },
  { code: 'pl', native: 'Polski', html: 'pl', file: 'pl' },
  { code: 'nl', native: 'Nederlands', html: 'nl', file: 'nl' },
].map((l) => ({ dir: 'ltr', ...l }));

export const DEFAULT_LANG = 'en';

const TRADITIONAL = ['hant', 'tw', 'hk', 'mo'];

/** Turns any `?lang=` value into one of the 20 codes; English when unknown. */
export function resolveLang(raw) {
  const parts = String(raw ?? '').toLowerCase().replaceAll('-', '_').split('_');
  if (parts[0] === 'zh') {
    return parts.some((p) => TRADITIONAL.includes(p)) ? 'zh_TW' : 'zh';
  }
  return LANGUAGES.find((l) => l.code === parts[0])?.code ?? DEFAULT_LANG;
}

export const languageOf = (code) => LANGUAGES.find((l) => l.code === code);
