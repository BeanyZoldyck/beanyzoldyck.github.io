<script>
	import { resolve } from '$app/paths';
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

		<section class="space-y-4 border-l-2 border-purple-700 pl-6 text-lg text-purple-400">
			<h2 class="text-2xl font-bold text-purple-300">programming hobbyist since 2018</h2>
			<p>
				i started teaching myself python in high school and have been making things ever since.
				along the way, i got into ML/webdev (non slop).
			</p>
			<p>
				some projects i've worked on that still live in my head rent-free, no down payment, 0% APR,
				with utilities included:
			</p>
			<ul class="list-disc space-y-3 pl-5 [&_a]:text-purple-700">
				<li>
					<strong><a href="https://github.com/BeanyZoldyck/llm.c" target="_blank">llm.c</a></strong>
					— a transformer i'm building from scratch in dependency-free C. still in progress.
				</li>
				<li>
					<strong>minesweeper solvers</strong> — a
					<a href="https://youtu.be/FPXdvievsSc" target="_blank">computer-vision version</a>
					that reads the board and plays using heuristics, and a newer implementation in Jev,
					<a href="https://github.com/BeanyZoldyck/jevsweeper" target="_blank">JevSweeper</a>.
				</li>
				<li>
					<strong><a href={resolve('/blog/EE/')}>ezeoke encryption</a></strong> — an experimental cipher i
					designed in 2019. <a href="https://youtu.be/RSrvundXGhw" target="_blank">demo</a>.
				</li>
				<li>
					<strong>
						<a
							href="https://github.com/BeanyZoldyck/provenance/tree/main/firmware/tdongle-s3-bridge"
							target="_blank">raspberry pi setup dongle</a>
					</strong>
					— ESP32-S3 firmware written in C to bootstrap a headless pi and display its address for
					SSH or VNC. <a href="https://youtu.be/ARSFQobbRds" target="_blank">demo</a>.
				</li>
			</ul>
		</section>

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
      {#each skills.sort(() => Math.random()-0.5) as skill (skill)}
        <Skill {skill}></Skill>

{/each}
		</div>
	</div>
</section>
