# Minos

**English** · [Português (Brasil)](README.pt-BR.md)

Minos turns the output of AI agent work into a web page you can share. It takes structured data (the progress of an
orchestration, an explanation of code or an implementation proposal), checks it and builds the HTML page. It is part of
[Hades](https://github.com/The-Hades-Organization/Hades-Skill), with a CLI and a desktop app written in Rust.

If this tool is useful to you, consider leaving a ⭐: it helps other people find it.

## Crates

- `crates/minos-core`: business rules, no interface.
- `crates/minos-cli`: the `minos` binary (clap).
- `crates/minos-app`: exported gpui view and the `minos-app` binary.

## Status

- **CLI:** the `minos` binary covers the commands of the Minos in Hades (`list`, `schema`, `publish`, `link` and
  `open`). `open <output>` opens the published link, or the local page when there is none; `open <output> --local` always
  opens the page generated on this machine and fails, saying how to generate it again, when the file is gone. Parity with
  the TypeScript version runs in CI and blocks the merge when they diverge: 173 of 173 cases match.
- **App:** `minos-app` has the 4 screens: Publicações (publications), Nova página (new page), Página do time (team page)
  and Configurações (settings). In the detail of an output with a link, Abrir local (open locally) opens the page on
  this machine. The app can be embedded in the Hades panel (`FerramentaEmbutida`).
- **Enable it in Hades:** with `HADES_MINOS_IMPL=rust` (Configurações, Minos group), `hades minos …` calls the `minos`
  binary from `HADES_MINOS_BIN` or from PATH. Without the binary, the command fails with code 69 and does not fall back
  to TypeScript. The default `ts` keeps using the TypeScript version, and publishing from the Hades panel stays in TS.

## Known limitations

- **X11:** under X11 (or Xwayland), the screen sometimes stays on the first frame ("carregando…", loading) after the
  data has arrived: the view state is correct and the window does not repaint. This does not happen on native Wayland.
  The defect is in gpui's x11 backend, and Minos has no workaround for it.

## Screenshots

`minos-app` in the light and dark themes. The data is fictional, set up in a sample HOME.

| Screen | Light | Dark |
| --- | --- | --- |
| Publicações (publications), with the detail of an output open in the side panel | ![Publicações, light theme](docs/identidade/minos-publicacoes-claro.png) | ![Publicações, dark theme](docs/identidade/minos-publicacoes-escuro.png) |
| Nova página (new page), with the preview of a proposal | ![Nova página, light theme](docs/identidade/minos-nova-claro.png) | ![Nova página, dark theme](docs/identidade/minos-nova-escuro.png) |
| Nova página (new page), with the source rejected by the template | ![Nova página with a rejection, light theme](docs/identidade/minos-nova-recusa-claro.png) | ![Nova página with a rejection, dark theme](docs/identidade/minos-nova-recusa-escuro.png) |
| Página do time (team page) | ![Página do time, light theme](docs/identidade/minos-time-claro.png) | ![Página do time, dark theme](docs/identidade/minos-time-escuro.png) |
| Configurações (settings) | ![Configurações, light theme](docs/identidade/minos-configuracoes-claro.png) | ![Configurações, dark theme](docs/identidade/minos-configuracoes-escuro.png) |

## Relationship with Hades-Skill

This is part of the Rust rewrite of the [Hades-Skill](https://github.com/The-Hades-Organization/Hades-Skill) tools. Hades-Skill remains the source until the cutover, when it starts calling the binary.

## License

MIT. See `LICENSE`.
