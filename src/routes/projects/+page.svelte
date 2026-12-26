<script lang="ts">
	import { projects, type ProjectItem } from '$lib/content';
	import Project from './project.svelte';

	const remove = (item: string, array: string[]) => {
		if (array.length > 1) {
			array.splice(array.indexOf(item), 1);
		} else {
			array.pop();
		}
	};

	let skills = $state<string[]>([]);

	let filtered: ProjectItem[] = $derived.by(() => {
		const result: ProjectItem[] = [];
		for (const pj of projects) {
			if (pj.skills.split(' ').filter((sk) => skills.includes(sk)).length !== skills.length) {
				continue;
			}
			if (result.some((fpj) => fpj.title === pj.title)) continue;
			result.push(pj);
		}
		return result;
	});

	const updateSkills = () => {
		const tempSkill = document.getElementById('tempskill')?.textContent ?? '';
		if (skills.includes(tempSkill)) {
			remove(tempSkill, skills);
		} else if (tempSkill) {
			skills.push(tempSkill);
		}
	};
</script>

<section class="py-20">
	<div class="grid grid-cols-2">
		<h1 class="mb-8 text-4xl font-bold text-purple-300">projects</h1>
		{#if skills.length > 0}
			<button
				type="button"
				id="skillbank"
				onclick={() => {
					skills = [];
				}}
				class="self-start text-left text-white"
			>
				filters: {skills.join(', ')}
			</button>
		{/if}
	</div>
	<!-- svelte-ignore a11y_click_events_have_key_events, a11y_no_static_element_interactions -->
	<div class="space-y-8" onclick={updateSkills}>
		{#if skills.length === 0}
			{#each [...projects].sort(() => Math.random() - 0.5) as project (project.title)}
				<Project {project} />
			{/each}
		{:else}
			{#each filtered as project (project.title)}
				<Project {project} />
			{/each}
		{/if}
	</div>
	<p id="tempskill" class="h-0 w-0 text-black">{skills}</p>
	<p id="clicked" class="h-0 w-0 text-black">0</p>
</section>
