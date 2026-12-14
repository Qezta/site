<script lang="ts">
  import SourceLink from "@qezta/ui/components/atoms/SourceLink.svelte";
  import SiteFooter from "$lib/components/SiteFooter.svelte";

  const projects = ["company-framework", "infra", "ui"];
</script>

<div class="homepage">
  <div class="logo-mark">
    <img src="./qezta.gif" alt="Animated Qezta torus logo" class="logo" />
    <span class="trademark-symbol" aria-hidden="true">™</span>
  </div>

  <h1>Qezta</h1>
  <p>Software, infrastructure and developer tools.</p>
  <a href="mailto:hello@qezta.com">hello@qezta.com</a>

  <section aria-labelledby="projects">
    <h2 id="projects">Projects on GitHub</h2>
    <nav aria-labelledby="projects">
      {#each projects as project (project)}
        <a href={`https://github.com/Qezta/${project}`}>{project}</a>
      {/each}
    </nav>
  </section>

  <SiteFooter />
</div>

<SourceLink repo="https://github.com/Qezta/site" />

<style lang="scss">
  /* Use the same captured shader frame only when WebGL is unavailable. */
  :global(body.portfolio-static::before) {
    content: "";
    position: fixed;
    inset: 0;
    z-index: -1;
    pointer-events: none;
    background: #000 var(--shader-grain) repeat;
    background-size: 256px 256px;
  }

  .homepage {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    box-sizing: border-box;
    width: min(100%, 48rem);
    min-height: 80vh;
    margin-inline: auto;
    text-align: center;
    padding: 2rem;
    padding-bottom: 6rem;
    gap: 1.5rem;
  }

  .logo-mark {
    position: relative;
    width: 100%;
    max-width: 250px;
    margin-bottom: 1rem;
  }

  .logo {
    display: block;
    width: 100%;
    height: auto;
  }

  .trademark-symbol {
    position: absolute;
    right: 0.5rem;
    bottom: 0.5rem;
    color: #f5f5f5;
    font:
      1.125rem/1 system-ui,
      sans-serif;
  }

  h1,
  h2 {
    font-family: "SFMono-Regular", Consolas, "Liberation Mono", monospace;
    font-weight: 500;
    letter-spacing: 0.02em;
    color: #eee;
  }

  h1 {
    margin-bottom: 0.5rem;
    font-size: clamp(1.5rem, 5vw, 2rem);
  }

  // Let copy wrap: `nowrap` clipped both edges of centred text on phones.
  p {
    line-height: 1.6;
    max-width: 40rem;
    color: #bbb;
  }

  h2 {
    font-size: 1.1rem;
  }

  nav {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    column-gap: 1.5rem;
    font-family: monospace;
  }

  nav a {
    line-height: 44px;
  }

  a:focus-visible {
    outline: 2px solid var(--highlight);
    outline-offset: 4px;
    border-radius: 0;
  }

  a {
    text-decoration: underline;
    font-weight: 500;

    &:hover {
      color: #fff;
    }
  }
  // This site's controls follow the portfolio without changing the shared component.
  .homepage ~ :global(.source-link) {
    box-sizing: border-box;
    min-height: 44px;
    padding: 0 14px;
    bottom: calc(20px + env(safe-area-inset-bottom));
    left: calc(20px + env(safe-area-inset-left));
    border: 1px solid #777;
    border-radius: 0;
    background: #090909;
    color: #f5f5f5;
    font-size: 12px;
    backdrop-filter: none;
    transition:
      border-color 0.15s ease,
      background-color 0.15s ease;
  }

  .homepage ~ :global(.source-link),
  .homepage ~ :global(.source-link *) {
    font-family: "SFMono-Regular", Consolas, "Liberation Mono", monospace;
  }

  .homepage ~ :global(.source-link:hover) {
    border-color: #f5f5f5;
    background: #222;
    transform: none;
    box-shadow: none;
  }

  .homepage ~ :global(.source-link:focus-visible) {
    outline: 2px solid #ff477f;
    outline-offset: 3px;
  }
</style>
