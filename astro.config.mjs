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
					label: 'Strategy & Research',
					items: [
						{ label: 'Product Reality', slug: 'dashbud/product-reality' },
						{ label: 'Offer Framework', slug: 'dashbud/offer-framework' },
						{ label: 'Elevator Pitches', slug: 'dashbud/elevator-pitches' },
						{ label: 'Messaging Workstreams', slug: 'dashbud/messaging-workstreams' },
						{ label: 'BI Competitor Research', slug: 'dashbud/research-bi-competitors' },
						{ label: 'B2B SaaS Messaging Research', slug: 'dashbud/research-b2b-saas-messaging' },
					],
				},
				{
					label: 'Reference Docs',
					items: [
						{ label: 'Product & Company Overview', slug: 'dashbud/product-overview' },
						{ label: 'Blueprint / Semantic Model UX', slug: 'dashbud/blueprint-ux' },
						{ label: 'Deliverables Inventory', slug: 'dashbud/inventory' },
						{ label: 'Project Context', slug: 'dashbud/project-context' },
					],
				},
				{
					label: 'Content',
					items: [
						{ label: 'The Lost Promise of BI', slug: 'dashbud/lost-promise-of-bi' },
						{ label: 'How It Works Page (2025)', slug: 'dashbud/how-it-works-2025' },
					],
				},
			],
		}),
	],
});
