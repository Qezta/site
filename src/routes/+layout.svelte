<script lang="ts">
  import { injectAnalytics } from '@vercel/analytics/sveltekit';
  import { injectSpeedInsights } from '@vercel/speed-insights/sveltekit';
  import { onMount } from 'svelte';
  import { browser } from '$app/environment';
  import '@qezta/ui/styles/global.scss';
  import '@qezta/ui/styles/fonts.scss';
  import Cursor from '@qezta/ui/components/atoms/Cursor.svelte';
  import TouchCursor from '@qezta/ui/components/atoms/TouchCursor.svelte';
  import { burst } from '@qezta/ui/cursor';

  injectSpeedInsights();
  injectAnalytics();

  let playClickSound: (() => void) | undefined;
  // The shared cursor parks at the page centre until it gets a mouse position.
  let pointerMoved = false;

  onMount(() => {
    if (!browser || window.innerWidth <= 500) return;

    const audioCtx = new window.AudioContext();
    const gainNode = audioCtx.createGain();
    gainNode.gain.value = 1;

    const request = new XMLHttpRequest();
    request.open('GET', 'sounds/click.mp3', true);
    request.responseType = 'arraybuffer';
    request.onload = function () {
      audioCtx.decodeAudioData(request.response, (buffer) => {
        playClickSound = () => {
          const source = audioCtx.createBufferSource();

          // Set playback rate between 0.6 and 1.3.
          source.playbackRate.value = Math.random() * 0.7 + 0.6;
          source.buffer = buffer;

          // Adjust volume based on cursor burst.
          gainNode.gain.exponentialRampToValueAtTime(
            Math.max($burst, 0.2),
            audioCtx.currentTime + 0.1
          );

          source.connect(gainNode);

          // Connect to output.
          gainNode.connect(audioCtx.destination);

          // Play sound.
          source.start(0);
        };
      });
    };
    request.send();
  });
</script>

<svelte:head>
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <meta property="og:type" content="website" />
  <meta property="og:site_name" content="Qezta" />
  <meta property="og:title" content="Qezta" />
  <meta property="og:description" content="Software, infrastructure and developer tools." />
  <meta property="og:image" content="https://www.qezta.com/og.png" />
  <meta property="og:image:width" content="512" />
  <meta property="og:image:height" content="512" />
  <meta property="og:image:alt" content="The Qezta torus logo" />
  <meta name="twitter:card" content="summary" />
  <meta name="theme-color" content="#000" />
  <title>Qezta</title>
</svelte:head>

<svelte:window
  on:mousemove={() => (pointerMoved = true)}
  on:mousedown={playClickSound}
  on:contextmenu={(e) => e.preventDefault()}
/>

<div class:cursor-parked={!pointerMoved}>
  <Cursor />
</div>
<TouchCursor />
<slot />

<style>
  .cursor-parked :global(.pointer) {
    visibility: hidden;
  }
</style>
