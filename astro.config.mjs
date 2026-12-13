import { defineConfig } from 'astro/config';
import mdx from '@astrojs/mdx';
import sitemap from '@astrojs/sitemap';
import { satteri } from '@astrojs/markdown-satteri';
import tailwindcss from '@tailwindcss/vite';
import { katexPlugin } from './src/plugins/katex.js';

export default defineConfig({
	site: 'https://figielak.dev',
	/* Fully static: dist/ is served by Cloudflare as static assets
	   (docs/architecture.md §1, docs/deploy.md). */
	output: 'static',
	integrations: [
		mdx(),
		/* Dev-only pages (/dev/*) stay out of the sitemap. */
		sitemap({ filter: (page) => !page.includes('/dev/') }),
	],
	markdown: {
		processor: satteri({
			features: { math: true },
			mdastPlugins: [katexPlugin()],
		}),
	},
	vite: { plugins: [tailwindcss()] },
});
