import en from './strings/en.json';

const files = import.meta.glob('./strings/*.json', { eager: true, import: 'default' });

/** Strings of one language by its code, as in strings/<code>.json. */
export const stringsOf = (code) => files[`./strings/${code}.json`];

/** Build-time text; the browser swaps it for the chosen language. */
export const t = (key) => {
  if (!(key in en)) throw new Error(`Missing string ${key}`);
  return en[key];
};
