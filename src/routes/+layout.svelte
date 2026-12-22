<script lang="ts">
	import './layout.css';
	import { resolve } from '$app/paths';
  import {onMount} from 'svelte'
  let blurbs: Array<string> = `artisinal, handwritten blogsite
completely handwritten website. (excluding the million libraries...)
despite the copius amounts of purple, this site isnt just ai..
I manually wrote this site's content—including that em dash
no matrices were multiplied in the writing of this site
No LLMs. just me, a keyboard, and copious free time
I want the 2 people visiting this site to know: I don't use AI to write (0/2 care)
all hallucinations on this site are my own
chukaze.dev is 99.9% promptless!
0-slop nothing-back-guarantee!!
this was written by 1 (me) person and zero (0) GPUs`.split('\n')
  let index = $state(Number.parseInt(Math.abs(Math.random())*blurbs.length))
  let blurb = $derived(blurbs[index]);
	let { children } = $props();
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
	<div class="mx-auto max-w-4xl px-6 text-sm text-purple-500" onclick={()=>{index++; index %= blurbs.length}}> {blurb}</div>
</footer>
