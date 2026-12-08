import { LANGUAGES } from '../../i18n/languages.js';
import { stringsOf } from '../../i18n/strings.js';

export const getStaticPaths = () => LANGUAGES.map(({ code }) => ({ params: { lang: code } }));

export const GET = ({ params }) => Response.json(stringsOf(params.lang));
