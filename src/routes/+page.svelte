<script lang="ts">
	import { onMount } from 'svelte';
	import { fade } from 'svelte/transition';
	import { resolve } from '$app/paths';
	import { latestBlog, latestProject, latestDemo } from '$lib/content';

	type CategoryId = 'about' | 'blog' | 'contact' | 'projects' | 'demos';
	type CategoryRoute = `/${CategoryId}`;

	interface Category {
		id: CategoryId;
		route: CategoryRoute;
	}

	type ContactLink =
		| { label: string; route: '/email'; external?: false }
		| { label: string; href: string; external: true };

	const previewLabels: Record<CategoryId, string> = {
		about: 'about',
		blog: 'latest blog',
		projects: 'latest project',
		demos: 'latest demo',
		contact: 'contact'
	};

	const contactLinks: readonly ContactLink[] = [
		{ label: 'email', route: '/email' },
		{ label: 'github', href: 'https://github.com/BeanyZoldyck', external: true },
		{ label: 'x', href: 'https://x.com/chuka_ze', external: true },
		{ label: 'linkedin', href: 'https://linkedin.com/in/chukaze', external: true }
	];

	let things = $state<Category[]>([
		{ id: 'about', route: '/about' },
		{ id: 'blog', route: '/blog' },
		{ id: 'contact', route: '/contact' },
		{ id: 'projects', route: '/projects' },
		{ id: 'demos', route: '/demos' }
	]);

	let active = $state<CategoryId | null>(null);

	onMount(() => {
		const shuffled = [...things];
		for (let i = shuffled.length - 1; i > 0; i--) {
			const j = Math.floor(Math.random() * (i + 1));
			[shuffled[i], shuffled[j]] = [shuffled[j], shuffled[i]];
		}
		things = shuffled;
	});
</script>

<svelte:head>
	<meta name="twitter:card" content="summary" />
	<meta name="twitter:title" content="chukaze" />
	<meta name="twitter:description" content="Chuka’s personal site, blog, and projects." />
</svelte:head>

<section class="py-20">
	<h1 class="mb-10 text-5xl font-bold text-purple-300 md:text-6xl">
		hi, i'm <span class="text-purple-200">chuka</span>
	</h1>

	<div class="flex flex-wrap gap-4">
		{#each things as thing (thing.id)}
			<a
				href={resolve(thing.route)}
				onmouseenter={() => (active = thing.id)}
				onmouseleave={() => {
					if (active === thing.id) active = null;
				}}
				onfocus={() => (active = thing.id)}
				onblur={() => {
					if (active === thing.id) active = null;
				}}
				class={[
					'border px-6 py-3 transition-colors',
					active === thing.id
						? 'border-purple-500 text-purple-200'
						: 'border-purple-700 text-purple-300 hover:border-purple-500'
				]}
			>
				[{thing.id}]
			</a>
		{/each}
	</div>

	<div class="mt-8 min-h-24">
		{#if active}
			<div out:fade={{ duration: 120 }}>
				{#key active}
					<div in:fade|global={{ duration: 200 }} class="border-l-2 border-purple-700 pl-6">
						<p class="mb-1 text-xs text-purple-500">{previewLabels[active]}</p>

						{#if active === 'about'}
							<a
								href={resolve('/about')}
								class="inline-block text-lg font-bold text-purple-200 decoration-purple-700 underline-offset-4 transition-colors hover:text-purple-100 hover:underline"
							>
								AI Engineer at Magic Hour
							</a>
							<p class="mt-1 text-sm text-purple-400">
								sideproject juggler · recovering hacakathon addict · sperging about local ai or
								hardware
							</p>
						{:else if active === 'blog'}
							<a
								href={resolve('/blog/[article]', { article: latestBlog.link })}
								class="inline-block text-lg font-bold text-purple-200 decoration-purple-700 underline-offset-4 transition-colors hover:text-purple-100 hover:underline"
							>
								{latestBlog.title}
							</a>
							<p class="mt-1 text-sm text-purple-400">{latestBlog.desc}</p>
						{:else if active === 'projects'}
							<a
								href={latestProject.link}
								target="_blank"
								rel="external noopener noreferrer"
								class="inline-flex items-baseline gap-1.5 text-lg font-bold text-purple-200 decoration-purple-700 underline-offset-4 transition-colors hover:text-purple-100 hover:underline"
							>
								<span>{latestProject.title}</span><span
									class="text-sm font-normal text-purple-500"
									aria-hidden="true">↗</span
								>
							</a>
							<p class="mt-1 text-sm text-purple-400">{latestProject.desc}</p>
						{:else if active === 'demos'}
							<a
								href={resolve('/demos/[demo]', { demo: latestDemo.link })}
								class="inline-block text-lg font-bold text-purple-200 decoration-purple-700 underline-offset-4 transition-colors hover:text-purple-100 hover:underline"
							>
								{latestDemo.name}
							</a>
							<p class="mt-1 text-sm text-purple-400">{latestDemo.desc}</p>
						{:else if active === 'contact'}
							<div class="flex flex-wrap items-baseline gap-x-2.5 gap-y-1 text-base">
								{#each contactLinks as link, i (link.label)}
									{#if i > 0}
										<span class="text-purple-700" aria-hidden="true">·</span>
									{/if}
									{#if link.external}
										<a
											href={link.href}
											target="_blank"
											rel="external noopener noreferrer"
											class="font-bold text-purple-200 decoration-purple-700 underline-offset-4 transition-colors hover:text-purple-100 hover:underline"
										>
											{link.label}
										</a>
									{:else}
										<a
											href={resolve(link.route)}
											class="font-bold text-purple-200 decoration-purple-700 underline-offset-4 transition-colors hover:text-purple-100 hover:underline"
										>
											{link.label}
										</a>
									{/if}
								{/each}
							</div>
						{/if}
					</div>
				{/key}
			</div>
		{/if}
	</div>
</section>
