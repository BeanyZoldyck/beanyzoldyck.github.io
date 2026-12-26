<script lang="ts">
	import { blogs } from '$lib/content';
	import Blog from './blog.svelte';
</script>

<section class="py-20">
	<h1 class="mb-8 text-4xl font-bold text-purple-300">blog</h1>

	<div class="space-y-8">
		{#each [...blogs].reverse() as blog (blog.link)}
			<Blog {blog} />
		{/each}
	</div>
</section>
