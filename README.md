# edgeemu-cli

<p>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/banner-dark.svg">
    <img src=".github/assets/banner-light.svg" width="830" alt="edgeemu-cli: ROM catalog search for the terminal">
  </picture>
  <br>
  <a href="https://github.com/topics/go"><img src="https://img.shields.io/badge/Go-0F766E?style=flat" alt="Go"></a>
  <a href="https://github.com/topics/cli"><img src="https://img.shields.io/badge/CLI-0F766E?style=flat" alt="CLI"></a>
  <a href="https://github.com/adzpm/edgeemu-cli/releases"><img src="https://img.shields.io/github/v/release/adzpm/edgeemu-cli?color=EEEEFB&amp;label=release&amp;labelColor=1A1AC8&amp;style=flat" alt="Latest release"></a>
  <a href="docs"><img src="https://img.shields.io/badge/docs-1A1AC8?style=flat" alt="Documentation"></a>
  <a href="https://github.com/adzpm/edgeemu-cli/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/adzpm/edgeemu-cli/ci.yml?label=ci&amp;labelColor=1A1AC8&amp;style=flat&amp;branch=main" alt="Build status"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/adzpm/edgeemu-cli?color=EEEEFB&amp;label=license&amp;labelColor=1A1AC8&amp;style=flat" alt="License"></a>
</p>

A command-line search for the ROM catalog of [edgeemu.net](https://edgeemu.net).
Find a game across 48 consoles or on one, pick the fields you want, and
get them as a list for you or as JSON, YAML, XML or CSV for a script.
`edgeemu dump` exports the whole index, past the site's cap of 100 results.

<p>
  <img src="docs/edgeemu.gif" width="830" alt="edgeemu: the list of consoles, a search across every console, a search on one console with chosen fields, the same as JSON, and a dump of one console to CSV">
</p>

```sh
brew install adzpm/tap/edgeemu
edgeemu search "chrono trigger"
```

## What it does

- **[Search](docs/COMMANDS.md#search--find-roms)** every console at once,
  or one with `-s`.
- **[List the consoles](docs/COMMANDS.md#systems--list-consoles)** and the
  IDs you pass to `-s`, cached for 24 hours.
- **[Dump the full index](docs/COMMANDS.md#dump--export-the-full-index)**
  of one console or of the whole site, with no cap on results.
- **[Choose the fields](docs/REFERENCE.md#columns)** and the
  **[output format](docs/REFERENCE.md#formats)**: `list`, `json`, `yaml`,
  `xml` or `csv`.
- **[Complete with Tab](docs/COMMANDS.md#install-completion--enable-tab-hints)**
  in zsh, bash and fish, console IDs included.

## Installation

**Homebrew** (macOS / Linux, recommended):

```sh
brew install adzpm/tap/edgeemu
```

**Go** (any OS with a Go toolchain):

```sh
go install github.com/adzpm/edgeemu-cli/cmd/edgeemu@latest
```

A `.deb` package, prebuilt binaries for macOS, Linux and Windows, and
building from source: [docs/INSTALL.md](docs/INSTALL.md).

## Usage

```sh
edgeemu search "chrono trigger"                # every console at once
edgeemu systems                                # the consoles and their IDs
edgeemu search sonic -s sega-genesis -l 5      # one console, top 5
edgeemu search sonic -c name,hash -f json      # chosen fields, as JSON
edgeemu dump -s sega-genesis -f csv > genesis.csv
edgeemu install-completion                     # Tab hints for your shell
```

What each command prints: [docs/USAGE.md](docs/USAGE.md). Every command
and flag: [docs/COMMANDS.md](docs/COMMANDS.md) and
[docs/REFERENCE.md](docs/REFERENCE.md).

## Disclaimer

edgeemu-cli only finds and shows information; it has no download command.
Every URL it prints is a public link that edgeemu.net publishes itself, and
what you do with the links is up to you. This project is not affiliated
with edgeemu.net or any console manufacturer. The full text:
[docs/DISCLAIMER.md](docs/DISCLAIMER.md).

## Documentation

| Page | What it covers |
|---|---|
| [Installation](docs/INSTALL.md) | Homebrew, the `.deb`, Go, prebuilt binaries, from source |
| [Usage](docs/USAGE.md) | the three commands of everyday use, with their output |
| [Commands](docs/COMMANDS.md) | `search`, `systems`, `dump`, `install-completion` and their flags |
| [Reference](docs/REFERENCE.md) | every flag, column and format |
| [FAQ](docs/FAQ.md) | the cap of 100 results, slow completion, downloads, slow dumps |
| [Development](docs/DEVELOPMENT.md) | the Taskfile, pinned tools, project layout |
| [Disclaimer](docs/DISCLAIMER.md) | what this tool is and is not |

## Contributing

Issues and pull requests are welcome. `task check` runs the format check,
vet, lint and the tests, as CI does; `task --list` shows the rest. More in
[docs/DEVELOPMENT.md](docs/DEVELOPMENT.md). The demo above is recorded
from a real session with `vhs docs/demo.tape` (see
[docs/demo.tape](docs/demo.tape)).

## Feedback

A console missing, a result that looks wrong, or a site change that broke
a command? [Open an issue](https://github.com/adzpm/edgeemu-cli/issues):
the command you ran and what it printed are enough.

## License

[MIT](LICENSE)

---

[adz.pm](https://adz.pm)
