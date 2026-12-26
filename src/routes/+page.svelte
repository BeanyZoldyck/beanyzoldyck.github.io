<script lang="ts">
	import { resolve } from '$app/paths';
	import Link from './link.svelte';
	let things: Array<'about' | 'contact' | 'blog' | 'projects'> = [
		'about',
		'blog',
		'contact',
		'projects',
    'demos'
	];
  let intros: Array<string> = `intermittent things doer
*not* a frontend dev...
committed to the "tech hipster" bit
your one-stop slop shop!
all hallucinations are my own
despite the copius amounts of purple, this site isnt just ai..
an artisinal, handwritten blogsite
lowercase enjoyer
dont look at the site's source code it'll ruin your day
this blog doesn't look good enough to call a "portfolio"`.split('\n')
  let index = $state(Number.parseInt(Math.abs(Math.random())*intros.length))
  let intro = $derived(intros[index]);
</script>

<svelte:head>
	<meta name="twitter:card" content="summary" />
	<meta name="twitter:title" content="chukaze" />
	<meta name="twitter:description" content="Chuka’s personal site, blog, and projects." />
</svelte:head>

<section class="py-20">
	<h1 class="mb-6 text-5xl font-bold text-purple-300 md:text-6xl">
		hi, i'm <span class="text-purple-200">chuka</span>
	</h1>
	<div class="inline-flex">
		<p class="mb-8 text-xl text-purple-400 md:text-2xl" onclick={()=>{index++; index %= intros.length}}>{intro}</p>
		<!-- <p class="mb-8 text-xl text-black hover:text-purple-400 md:text-2xl"> -->
		<!-- 	, typically in lowercase -->
		<!-- </p> -->
	</div>
	<div class="flex gap-4 col w-4 row">
		{#each things.sort(() => Math.random() - 0.5) as thing}
			<Link {thing} ></Link>
		{/each}
	</div>
</section>

<style>
  @media (max-width: 880px) {
	
	.row {
		display: grid;
	}

}
</style>
