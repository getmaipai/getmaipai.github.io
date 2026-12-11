<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/getmaipai/.github/main/brand/maipai-brand-logo-dark.png">
    <img src="https://raw.githubusercontent.com/getmaipai/.github/main/brand/maipai-brand-logo-light.png" alt="MaiPai" width="280">
  </picture>
</p>

# MaiPai front door

The public front door of MaiPai at [getmaipai.github.io](https://getmaipai.github.io/): one page that says what MaiPai is and links to each product site. It is plain HTML with no build step.

[Website](https://getmaipai.github.io/) · [Documentation](#documentation) · [Releases](https://github.com/getmaipai/getmaipai.github.io/releases) · [Sponsor](https://github.com/sponsors/JesseWebDotCom)

![The Media page in MaiPai Home, with rows of album and podcast cover art.](assets/home-media-light.jpg)

## What lives here

- `index.html` is the front page. It links to the sites for Stack, Home and Bot.
- `assets/` holds the screenshot the page shows.
- `bot/` is the built MaiPai Bot docs site, copied here so it is served at `/bot/`.
- `scripts/check.sh` runs the org docs gate.

## Change the page

1. Edit `index.html`. Links to a product site go in only after that site answers.
2. Run `bash scripts/check.sh --docs` and fix what it flags.
3. Push to `main`. GitHub Pages serves the root of `main`, with no workflow.

You'll know it worked when [getmaipai.github.io](https://getmaipai.github.io/) shows the change within a minute or two.

## Documentation

The product docs live on each product's site: [Stack](https://getmaipai.github.io/stack/), [Home](https://getmaipai.github.io/home/) and [Bot](https://getmaipai.github.io/bot/). To report a problem with this page, [open an issue](https://github.com/getmaipai/getmaipai.github.io/issues).

## How it was built

MaiPai front door was built with the help of AI. All code is tested and scanned before release.

## Sponsor

MaiPai is free and open source. Sponsorships pay for the hardware and time it takes to build and test it. [Sponsor on GitHub](https://github.com/sponsors/JesseWebDotCom).

<details>
<summary>Legal notice</summary>

MaiPai is open-source software for personal, self-hosted, non-commercial use by you and your household. It is not affiliated with, endorsed by, or sponsored by any platform it can connect to. All product names and trademarks belong to their respective owners. You are responsible for complying with the terms and laws that apply to you and the services you access.

</details>

Code and documentation are licensed under [AGPL-3.0](LICENSE).
