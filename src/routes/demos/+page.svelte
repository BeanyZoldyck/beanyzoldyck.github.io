<script lang="ts">
	import { demos } from '$lib/content';
	import Demo from './demo.svelte';
</script>

<section class="py-20">
	<h1 class="mb-8 text-4xl font-bold text-purple-300">demos</h1>

	<div class="space-y-8">
		{#each [...demos].reverse() as demo (demo.link)}
			<Demo {demo} />
		{/each}
	</div>
</section>
