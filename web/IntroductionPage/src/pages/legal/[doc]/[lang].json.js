import { readFileSync } from 'node:fs';
import { LANGUAGES } from '../../../i18n/languages.js';
import { DOCS, legalSource, renderLegal } from '../../../i18n/legal.js';

export const getStaticPaths = () =>
  DOCS.flatMap((doc) => LANGUAGES.map(({ code }) => ({ params: { doc, lang: code } })));

export const GET = ({ params }) =>
  Response.json(renderLegal(readFileSync(legalSource(params.doc, params.lang), 'utf8'), params.doc));
