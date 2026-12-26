<script lang="ts">
	import type { Snippet } from 'svelte';
	import { resolve } from '$app/paths';
	import { latestBlog, latestProject, latestDemo } from '$lib/content';

	type CategoryRoute = '/about' | '/blog' | '/projects' | '/demos' | '/contact';

	type ContactLink =
		| { label: string; route: '/email'; external?: false }
		| { label: string; href: string; external: true };

	const contactLinks: readonly ContactLink[] = [
		{ label: 'email', route: '/email' },
		{ label: 'github', href: 'https://github.com/BeanyZoldyck', external: true },
		{ label: 'x', href: 'https://x.com/chuka_ze', external: true },
		{ label: 'linkedin', href: 'https://linkedin.com/in/chukaze', external: true },
		{ label: 'devpost', href: 'https://devpost.com/cezeoke', external: true }
	];
</script>

<svelte:head>
	<meta name="twitter:card" content="summary" />
	<meta name="twitter:title" content="chukaze" />
	<meta name="twitter:description" content="Chuka’s personal site, blog, and projects." />
</svelte:head>

{#snippet row(label: string, route: CategoryRoute, action: string, body: Snippet)}
	<div
		class="group flex flex-col gap-1.5 border border-purple-900 px-5 py-4 transition-colors focus-within:border-purple-600 hover:border-purple-600 sm:flex-row sm:items-center sm:gap-6"
	>
		<div class="flex items-center justify-between sm:w-28 sm:shrink-0">
			<a
				href={resolve(route)}
				class="text-purple-300 transition-colors group-hover:text-purple-200"
			>
				[{label}]
			</a>
			<a
				href={resolve(route)}
				class="text-xs text-purple-500 transition-colors hover:text-purple-300 sm:hidden"
			>
				{action}
			</a>
		</div>
		<div
			class="min-w-0 flex-1 transition-opacity duration-150 [@media(hover:hover)]:pointer-events-none [@media(hover:hover)]:opacity-0 [@media(hover:hover)]:group-focus-within:pointer-events-auto [@media(hover:hover)]:group-focus-within:opacity-100 [@media(hover:hover)]:group-hover:pointer-events-auto [@media(hover:hover)]:group-hover:opacity-100"
		>
			{@render body()}
		</div>
		<a
			href={resolve(route)}
			class="hidden shrink-0 text-xs text-purple-500 transition-colors group-hover:text-purple-300 hover:text-purple-200 sm:inline"
		>
			{action}
		</a>
	</div>
{/snippet}

{#snippet aboutBody()}
	<div class="flex min-w-0 flex-col sm:flex-row sm:items-baseline sm:gap-2">
		<a
			href={resolve('/about')}
			class="shrink-0 font-bold text-purple-200 decoration-purple-700 underline-offset-4 transition-colors hover:text-purple-100 hover:underline"
		>
			AI video tooling at Magic Hour
		</a>
		<span class="min-w-0 truncate text-sm text-purple-500">
			<span class="hidden sm:inline" aria-hidden="true">· </span>14 hackathon awards
		</span>
	</div>
{/snippet}

{#snippet blogBody()}
	<div class="flex min-w-0 flex-col sm:flex-row sm:items-baseline sm:gap-2">
		<a
			href={resolve('/blog/[article]', { article: latestBlog.link })}
			class="shrink-0 font-bold text-purple-200 decoration-purple-700 underline-offset-4 transition-colors hover:text-purple-100 hover:underline"
		>
			{latestBlog.title}
		</a>
		<span class="min-w-0 truncate text-sm text-purple-500">
			<span class="hidden sm:inline" aria-hidden="true">— </span>{latestBlog.desc}
		</span>
	</div>
{/snippet}

{#snippet projectBody()}
	<div class="flex min-w-0 flex-col sm:flex-row sm:items-baseline sm:gap-2">
		<a
			href={latestProject.link}
			target="_blank"
			rel="external noopener noreferrer"
			class="inline-flex shrink-0 items-baseline gap-1 font-bold text-purple-200 decoration-purple-700 underline-offset-4 transition-colors hover:text-purple-100 hover:underline"
		>
			<span>{latestProject.title}</span><span
				class="text-sm font-normal text-purple-500"
				aria-hidden="true">↗</span
			>
		</a>
		<span class="min-w-0 truncate text-sm text-purple-500">
			<span class="hidden sm:inline" aria-hidden="true">— </span>{latestProject.desc}
		</span>
	</div>
{/snippet}

{#snippet demoBody()}
	<div class="flex min-w-0 flex-col sm:flex-row sm:items-baseline sm:gap-2">
		<a
			href={resolve('/demos/[demo]', { demo: latestDemo.link })}
			class="shrink-0 font-bold text-purple-200 decoration-purple-700 underline-offset-4 transition-colors hover:text-purple-100 hover:underline"
		>
			{latestDemo.name}
		</a>
		<span class="min-w-0 truncate text-sm text-purple-500">
			<span class="hidden sm:inline" aria-hidden="true">— </span>{latestDemo.desc}
		</span>
	</div>
{/snippet}

{#snippet contactBody()}
	<div class="flex flex-wrap items-baseline gap-x-2.5 gap-y-1">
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
{/snippet}

<section class="py-10 md:py-16">
	<h1 class="mb-12 text-5xl font-bold text-purple-300 md:text-6xl">
		hi, i'm <span class="text-purple-200">chuka</span>
	</h1>

	<div class="space-y-3">
		{@render row('about', '/about', 'more →', aboutBody)}
		{@render row('blog', '/blog', 'all →', blogBody)}
		{@render row('projects', '/projects', 'all →', projectBody)}
		{@render row('demos', '/demos', 'all →', demoBody)}
		{@render row('contact', '/contact', 'all →', contactBody)}
	</div>
</section>
