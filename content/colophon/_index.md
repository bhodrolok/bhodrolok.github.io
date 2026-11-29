+++
template = "prose.html"

title = "/colophon"
description = "Metainformation about this website"
insert_anchor_links = "right"

[extra]
lang = 'en'
comment = true
title = "/colophon"
subtitle = "About this website"
+++

- ***Hosting***: Done on a small Debian-based [VPS](https://en.wikipedia.org/wiki/Virtual_private_server), served via [Nginx](https://nginx.org/) like millions of other (apparently it powers 30% of all websites, crazy...).
- ***Build & deploy***: The source is first pulled from [GitHub](https://github.com/bhodrolok/bhodrolok.github.io) and rebuilt on the server with a small build script. The git history also sources the created/modified dates, iteration counts, and the "Recently edited" cards on the home page.
- ***First published***: May 11, 2023. Was previously hosted on GitHub Pages and Cloudflare Pages.
- ***Technologies used***: Developed and built using [zola](https://github.com/getzola/zola), a Rust-based static site generator, with a custom theme called [`adda`](https://github.com/bhodrolok/bhodrolok.github.io/tree/main/themes/adda), made for this site inspired by other Zola themes including [serene](https://github.com/isunjn/serene/).
- ***Typography***: Fonts used are [Karma](https://fonts.google.com/specimen/Karma) and [Work Sans](https://fonts.google.com/specimen/Work+Sans).
    - These are [self-hosted](https://github.com/bhodrolok/bhodrolok.github.io/tree/main/static/fonts).
- ***Icons***: SVG icons sourced from [Remix Icon](https://remixicon.com) and [Font Awesome](https://fontawesome.com). Favicon made with [Microsoft Designer](https://designer.microsoft.com).
    - These are [self-hosted](https://github.com/bhodrolok/bhodrolok.github.io/tree/main/static/icon) as well.
- ***Testing***: Conducted in the latest versions of: 
    - Google Chrome
    - Microsoft Edge
    - Mozilla Firefox
    - Safari
    - [Floorp](https://github.com/Floorp-Projects/Floorp)
- ***Commenting system***: Previously enabled by [giscus](https://giscus.app) which uses [GitHub Discussions](https://github.com/features/discussions).
    - Will _eventually_ migrate to remark42 or something similar...
- _Any_ questions or concerns about this website, or its operation, can be submitted by:
    - reaching out to me (contact links in the footer or in [this page](../contacts) ) 
    - creating a [GitHub issue](https://github.com/bhodrolok/bhodrolok.github.io/issues) for this repo
  
---
> A colophon is a page or section, like a footer, of a site that describes how the site is made, with what tools, supporting what technologies. -- [IndieWeb](https://indieweb.org/colophon)

This page is a digital adaptation of a colophon from it's [historical usage](https://en.wikipedia.org/wiki/Colophon_(publishing)) in publishing.
