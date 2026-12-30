<script>
	import { resolve } from '$app/paths';
	import Skill from './skill.svelte';
  let skills = [

			"Programming (Python/C/Typescript)",
			"Embedded Systems/Microcontrollers",
			"Math (mostly Calculus)",
			"Machine Learning",
			"Lifting (Bench Press & Deadlift)",
      "FPS (peak Masters 3 OW, Ascendant 2 Valorant)"
  ]
</script>

<section class="py-20">
	<h1 class="mb-8 text-4xl font-bold text-purple-300">about</h1>

	<div class="space-y-6">
		<div class="border-l-2 border-purple-700 pl-6">
			<p class="text-lg text-purple-400">i'm someone who loves to learn by doing things.</p>
		</div>

		<section class="space-y-4 border-l-2 border-purple-700 pl-6 text-lg text-purple-400">
			<h2 class="text-2xl font-bold text-purple-300">storied programming hobbyist </h2>
			<p>
				i started teaching myself python in high school and have been making things ever since.
				most recently i got into ML/webdev (non slop).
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
					that reads the board and plays using heuristics, and a newer implementation with decision models:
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
		<section class="space-y-4 border-l-2 border-purple-700 pl-6 text-lg text-purple-400">
			<p>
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
			<h2 class="text-2xl font-bold text-purple-300">hackathons</h2>
			<p>
				in 2026, i won 14 awards across 9 hackathons (counting  "most questionable use of 24 hours" at UC Berkeley, and the MLH x DEV.to writing challenge for Provenance)
			</p>
			<ul class="list-disc space-y-3 pl-5 [&_a]:text-purple-700">
				<li>
					<strong><a href="https://devpost.com/software/neurogrep" target="_blank">Provenance</a></strong>
					— 2nd overall at Hack The Nest. <a href={resolve('/blog/prov/')}>write-up</a>.
				</li>
				<li>
					<strong><a href="https://devpost.com/software/ender-s-bench" target="_blank">Ender's Bench</a></strong>
					— Best Use of Spacetime at Cal Hacks 13.0.
				</li>
				<li>
					<strong><a href="https://devpost.com/software/peeki" target="_blank">:Peeki</a></strong>
					— won the Relay Interactive Agents track at MHacks 2026.
				</li>
				<li>
					<strong><a href="https://devpost.com/software/moggie" target="_blank">MOGGIE</a></strong>
					— Best Use of QNX and Most Creative Use of Pika at the UC Berkeley AI Hackathon 2026.
				</li>
				<li>
					<strong><a href="https://devpost.com/software/tether-nw1i2x" target="_blank">Tether</a></strong>
					— 1st overall at WayneHacks 4.
				</li>
				<li>
					<strong><a href="https://devpost.com/software/hijac" target="_blank">Hijac</a></strong>
					— 1st in the Social Impact track at JacHacks.
				</li>
				<li>
					<strong><a href="https://devpost.com/software/embettered" target="_blank">PinPoint</a></strong>
					— 2nd overall and MLH Best Use of Vultr at Grizzhacks 8.
				</li>
				<li>
					<strong><a href="https://devpost.com/software/x-wrapped" target="_blank">X Wrapped</a></strong>
					— Best Use of Magic Hour at FalconHacks by MongoDB.
				</li>
				<li>
					<strong><a href="https://devpost.com/software/checkpoint-bywsm1" target="_blank">Checkpoint</a></strong>
					— won the Hardware Track and the Jaseci Labs award for Best Use of Agentic AI at
					RocketHacks 2026.
				</li>
			</ul>
		</section>

		<div class="border-l-2 border-purple-700 pl-6">
			<p class="text-lg text-purple-400">
        my current favorite harness is opencode. I usually make and deploy apps with sveltekit, firebase, cloudflare, and/or react.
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
				my current favorite models are <a href="https://huggingface.co/facebook/sam3.1" class="text-purple-700" target="_blank"
					>sam3.1</a
				>, <a href="https://aistudio.google.com/docs/models/gemini-decision-1" class="text-purple-700" target="_blank"
					>gemini-decision-1</a
				>/<a href="https://typesafe.ai/blog/jev-1-14" class="text-purple-700" target="_blank"
					>jev</a
				>, <a href="https://x.com/chuka_ze/status/2136814731130273951?s=20" class="text-purple-700" target="_blank"
					>gemini 4 neon</a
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
