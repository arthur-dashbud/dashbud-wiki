// @ts-check
import { defineConfig } from 'astro/config';
import starlight from '@astrojs/starlight';

export default defineConfig({
	server: { port: 4400 },
	integrations: [
		starlight({
			title: 'Dashbud Wiki',
			customCss: ['./src/styles/custom.css'],
			sidebar: [
				{
					label: 'Dashbud',
					collapsed: true,
					items: [{ autogenerate: { directory: 'dashbud', collapsed: true } }],
				},
			],
		}),
	],
});
