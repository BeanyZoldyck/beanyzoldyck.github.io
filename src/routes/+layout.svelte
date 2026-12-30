<script lang="ts">
	import './layout.css';
	import { resolve } from '$app/paths';
  import {onMount} from 'svelte'
  let blurbs: Array<string> = `all hallucinations are my own
ever since I was a kid, I dreamt of optimizing inference pipelines
i use debian sid btw
I did not care for Rust. It insists upon itself.
“grep? The claude code tool?”
if your agents arent planning an escape, are you truly prompting hard enough?
"I wouldn’t know, I don’t make typos in my prompts."
i havent manually written a commit message in months
push an API key to hub? new agent. accidentally 'rm -rf *'? new agent.
get curved by your crush? '/clear'
if you ever get the urge to correct somebody, remember you cant make an model change its system prompt via api
real ibm BOBMAXXER 
claudelets dni
powered by IBM Bob and a prayer
I am tokenuinely losing it 
>1.0 hackathon prize / hackathons attended ratio
no crying in the casino
there was a time I felt insecure about not being good at regex
do not subscribe to the "pointers are complicated" meme
any laptop above 14" is a meme
I'm too lazy to install a debugger
compute was never the moat. it was always scaling laws
open weights enjoyer
90% of software "engineers" are slop merchants with zero attention to detail. t. that 90%
bloated yet not suited for anything in particular
just velocity brained
nonstandard queries only
perpetually sidequesting
my favorite color is purple/black, if you couldn't tell
intermittent things doer
I'm *not* a frontend dev...
despite the copius amounts of purple, this site isnt just ai..
this blog doesn't look good enough to call a "portfolio"
an artisinal, handwritten blogsite
lowercase enjoyers 
dont look at the site's source code it'll ruin your day
committed to the "tech hipster" bit
I stopped seeing it as cheating myself, and succumbed to the vibes
why would you ever spend your token money on your gf, family, or food?`.split('\n')
  let index = $state(Number.parseInt(Math.abs(Math.random())*blurbs.length))
  let blurb = $derived(blurbs[index]);
	let { children } = $props();

	type Theme = 'purple' | 'gruvbox';
	let theme = $state<Theme>('purple');

	onMount(() => {
		theme = document.documentElement.dataset.theme === 'gruvbox' ? 'gruvbox' : 'purple';
	});

	function toggleTheme() {
		const next: Theme = theme === 'gruvbox' ? 'purple' : 'gruvbox';
		theme = next;
		if (next === 'gruvbox') {
			document.documentElement.dataset.theme = 'gruvbox';
		} else {
			delete document.documentElement.dataset.theme;
		}
		try {
			localStorage.setItem('theme', next);
		} catch {}
	}
onMount(()=>{return;
const starsWrapper = document.querySelector("body");


const stars = new Array(400).fill(0).map(() => {

  const star = document.createElement("div");
  star.classList.add("star");
  const colors = "viol2t orange red yellow".split(' ');
    if (Math.random() < 0.24) {
      let color = colors[Number.parseInt(Math.random()*colors.length)];
      star.classList.add(color)
  }
      else {

      star.classList.add("white")
      }

  starsWrapper?.append(star);


  const side = !Math.random() < (window.innerWidth/(window.innerWidth+window.innerHeight));
  return {

    star,

    x: Math.random() * window.innerWidth,

    y: 0, //window.innerWidth,//Math.random() * window.innerHeight,

    r: Math.random() * 2

  };

});



function update() {

  stars.forEach((star) => {

    star.x -= star.r;

    star.y += star.r;

    if (star.x > window.innerWidth || star.y > window.innerHeight || star.y < 0 || star.x < 0) {

      let pos = Math.floor(Math.random() * window.innerWidth);

      let h = Math.floor(Math.random() * window.innerHeight);

      star.x = pos;

      star.y = 0;

    }




    star.star.style.transform = `translate(${star.x}px, ${star.y}px) scale(${star.r})`;

    star.star.style.opacity = `${star.r / 2}`;

  });

  requestAnimationFrame(update);

}



requestAnimationFrame(update);
})
</script>

<svelte:head>
	<title>chukaze</title> </svelte:head>

<header class="border-b border-purple-900 bg-black py-4">
	<nav class="mx-auto flex max-w-4xl items-center justify-between px-2 md:px-6">
		<a href={resolve('/')} class="text-white pl-2">home</a>
		<div class="flex gap-3 text-sm md:text-base md:gap-6">
			<a href={resolve('/about')} class="text-purple-300 hover:text-purple-200">about</a>
			<a href={resolve('/projects')} class="text-purple-300 hover:text-purple-200">projects</a>
			<a href={resolve('/contact')} class="text-purple-300 hover:text-purple-200">contact</a>
			<a href={resolve('/blog')} class="text-purple-300 hover:text-purple-200">blog</a>
			<a href={resolve('/demos')} class="text-purple-300 hover:text-purple-200">demos</a>
		</div>
	</nav>
</header>

<main class="mx-auto min-h-screen max-w-4xl px-6 py-12 star">
	{@render children()}
</main>

<footer class="mt-12 border-t border-purple-900 py-6">
	<div class="mx-auto flex max-w-4xl items-center justify-between gap-4 px-6">
		<button
			type="button"
			class="cursor-pointer text-left text-sm text-purple-500"
			onclick={() => {
				index++;
				index %= blurbs.length;
			}}
		>
			{blurb}
		</button>
		<button
			type="button"
			onclick={toggleTheme}
			aria-label="Toggle color theme"
			class="shrink-0 cursor-pointer border border-purple-900 px-2.5 py-1 text-xs text-purple-300 transition-colors hover:border-purple-500 hover:text-purple-200"
		>
			[theme: {theme}]
		</button>
	</div>
</footer>
