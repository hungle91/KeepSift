import { defineConfig } from 'astro/config';

export default defineConfig({
  site: 'https://keepsift.xocami.com',
  // privacy.html, served by Cloudflare Pages as /privacy.
  build: { format: 'file' },
});
