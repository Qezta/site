<script lang="ts">
  import { page } from "$app/state";

  const missing = $derived(page.status === 404);
</script>

<svelte:head>
  <title>{page.status} · Qezta</title>
  <meta name="robots" content="noindex" />
</svelte:head>

<main class="error-page">
  <a href="/" class="logo-link" aria-label="Qezta home">
    <img src="/qezta.gif" alt="" class="logo" />
  </a>

  <h1>{page.status}</h1>
  <p>
    {#if missing}
      This page doesn't exist, or it moved.
    {:else}
      Something went wrong loading this page.
    {/if}
  </p>
  <a href="/" class="home">Back to qezta.com</a>
</main>

<style lang="scss">
  .error-page {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    box-sizing: border-box;
    width: min(100%, 48rem);
    min-height: 80vh;
    margin-inline: auto;
    padding: 2rem;
    gap: 1rem;
    text-align: center;
  }

  .logo-link {
    display: block;
    width: min(40vw, 160px);
  }

  .logo {
    display: block;
    width: 100%;
    height: auto;
  }

  h1 {
    margin: 0;
    font-family: "SFMono-Regular", Consolas, "Liberation Mono", monospace;
    font-size: clamp(4rem, 18vw, 8rem);
    font-weight: 500;
    letter-spacing: 0.05em;
    line-height: 1;
    color: #eee;
  }

  p {
    margin: 0;
    line-height: 1.6;
    color: #bbb;
  }

  .home {
    font-family: "SFMono-Regular", Consolas, "Liberation Mono", monospace;
    line-height: 44px;
    text-decoration: underline;

    &:hover {
      color: #fff;
    }

    &:focus-visible {
      outline: 2px solid var(--highlight);
      outline-offset: 4px;
    }
  }
</style>
