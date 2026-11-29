# Bhodrolok.github.io

🔍 Source code for my personal website 💻.

---

Built with [Zola](https://www.getzola.org/) (v0.23.6) and the custom, in-repo
[`adda`](themes/adda) theme. No theme submodules — the whole theme lives in
`themes/adda/` and is configured from `zola.toml`.

## Pages

`/` · `/about` · `/uses` · `/now` · `/colophon` · `/contacts` · `/blogroll` ·
`/links` · `/sitemap`

## Local development

Zola needs to be installed ([installation docs](https://www.getzola.org/documentation/getting-started/installation/)).

```sh
./scripts/serve.sh        # build-info + zola serve
./scripts/build.sh        # build-info + zola build + build-time injection
```

`scripts/build.sh` is the important one. It:

1. runs `scripts/build-info.sh`, which reads the site's git history and writes
   a gitignored `build-info.json` (latest commit SHA + date, per-page
   created/modified dates, iteration counts, recently edited pages);
2. runs `zola build`, measures how long it took, stores that duration in
   `build-info.json` and rebuilds so the footer shows the real value.

Plain `zola build` / `zola serve` still works: the footer and page metadata
simply omit the git-derived parts (the template's `load_data` is `required=false`).

> [!NOTE]
> Chart the iteration counts and "recently edited" cards only reflect
> *committed* changes. Commit, then re-run `./scripts/build-info.sh`
> (or `./scripts/serve.sh`) to refresh them.

## Deploy

Pushing to `main` triggers `.github/workflows/deploy-site.yaml`, which checks
out with full history (`fetch-depth: 0` — required for the git metadata),
installs Zola, runs `scripts/build.sh`, and publishes `public/` to `gh-pages`.

## Customisation

Everything site-specific lives in `zola.toml` under `[extra]`:
identity, nav, contact links, footer toggles, SEO defaults, default colour
mode. The four palettes (light, dark, cyberpunk, coffee) live in
`themes/adda/sass/adda.scss`; the theme switch is a native `<select>` in the
header, persisted with `localStorage` and defaulting to the OS preference.
