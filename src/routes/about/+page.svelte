<script>
	import Skill from './skill.svelte';
  let skills = [

			"Programming (Python/C/Typescript)",
			"Embedded Systems/Microcontrollers",
			"Math (mostly Calculus)",
			"Machine Learning",
			"Lifting (Bench Press & Deadlift)",
  ]
</script>

<section class="py-20">
	<h1 class="mb-8 text-4xl font-bold text-purple-300">about</h1>

	<div class="space-y-6">
		<div class="border-l-2 border-purple-700 pl-6">
			<p class="text-lg text-purple-400">i'm someone who loves to learn by doing things.</p>
		</div>

		<div class="border-l-2 border-purple-700 pl-6">
			<p class="text-lg text-purple-400">
				i am self taught in programming, first learning python in highscool and from there getting into ML/webdev (non slop).
			</p>
		</div>

		<div class="border-l-2 border-purple-700 pl-6">
			<p class="text-lg text-purple-400">
				I am employed at <a
					href="https://magichour.ai"
					class="text-purple-700"
					target="_blank"
				>
					Magic Hour</a
				>, where I enjoy researching and developing AI video tooling
			</p>
		</div>
		<div class="border-l-2 border-purple-700 pl-6">
			<p class="text-lg text-purple-400">
				my hobbies include <a
					href="https://x.com/chuka_ze/status/2125090414302802039?s=20"
					class="text-purple-700"
					target="_blank"
				>
					lifting</a
				> & 
				<!-- <a href="https://youtu.be/5QIY6ID1YlM" class="text-purple-700" target="_blank">Overwatch</a>,  -->
				<a href="https://devpost.com/cezeoke" class="text-purple-700" target="_blank">hackathons</a
				>
        <!-- linked are my proudest acheivments in those passions. -->
			</p>
		</div>

		<div class="border-l-2 border-purple-700 pl-6">
			<p class="text-lg text-purple-400">
        my current favorite harness is opencode. I usually make and deploy apps with sveltekit, firebase, react, and/or cloudflare.
			</p>
		</div>
		<div class="border-l-2 border-purple-700 pl-6">
			<p class="text-lg text-purple-400">
				i am <a href="https://www.16personalities.com/" class="text-purple-700" target="_blank"
					>INTJ</a
				>, 22.5
				<a href="https://ffmicalculator.org/" class="text-purple-700" target="_blank">FFMI</a>, and
				my favorite color is purple/black, if you couldn't tell.
			</p>
		</div>

		<div class="border-l-2 border-purple-700 pl-6">
			<p class="text-lg text-purple-400">
				my current favorite models are <a href="https://aistudio.google.com/docs/models/gemini-3.8-flash" class="text-purple-700" target="_blank"
					>gemini3.8-flash</a
				> (for vl), <a href="https://aistudio.google.com/docs/models/gemini-decision-1" class="text-purple-700" target="_blank"
					>gemini-decision-1</a
				>/<a href="https://typesafe.ai/blog/jev-1-14" class="text-purple-700" target="_blank"
					>jev</a
				>, <a href="https://x.com/chuka_ze/status/2122833136467763578" class="text-purple-700" target="_blank"
					>opus 5.5</a
				>, and <a href="https://huggingface.co/Qwen/Qwen4-35B-A3B" class="text-purple-700" target="_blank"
					>qwen4</a
				> (or really anything from The Big Baba).			</p>
		</div>
		<h2 class="mt-12 mb-6 text-2xl font-bold text-purple-300">passions</h2>
		<div class="grid gap-3">
      {#each skills.sort(() => Math.random()-0.5) as skill}
        <Skill {skill}></Skill>

{/each}
		</div>
	</div>
</section>
