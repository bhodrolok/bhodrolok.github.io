# source?

🔍 Source code for my personal website 💻.

---

Built with [Zola](https://www.getzola.org/) (v0.23.6) and the custom, in-repo
[`adda`](themes/adda) theme. No theme submodules — the whole theme lives in
`themes/adda/` and is configured from `zola.toml`.

## Local development

Zola needs to be installed ([installation docs](https://www.getzola.org/documentation/getting-started/installation/)).

```sh
./scripts/serve.sh
./scripts/build.sh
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

## Deployment

Pushing to `main` triggers `.github/workflows/deploy-site.yaml`, which checks
out with full history (`fetch-depth: 0` — required for the git metadata),
installs Zola, runs `scripts/build.sh`, and publishes `public/` to `gh-pages`.

Detailed documentation for creating a site like this of your own using zola can be found [here](https://www.getzola.org/documentation/getting-started/overview/).

---

Zola is part of the `Jamstack` (JavaScript, APIs, and Markup) _ecosystem_, which is a modern, simple, cross-platform, web development *approach* that emphasizes _pre-building_ websites and serving them as static files really fast.

> [!NOTE]
> This is different from sites built using Server-Side Rendering ([SSR](https://developer.mozilla.org/en-US/docs/Glossary/SSR)) where the output HTML pages are rendered dynamically on a server for each new user request, instead of serving pre-rendered/built pages. 

You can read more about Jamstack [here](https://jamstack.org/) along with a list of other similar SSGs [here](https://jamstack.org/generators/).