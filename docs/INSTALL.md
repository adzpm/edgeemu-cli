# Installation

Pick whichever way suits you — all of them install the same `edgeemu` binary.

**Homebrew** (macOS / Linux, recommended):

```sh
brew install adzpm/tap/edgeemu
```

**Debian / Ubuntu** — download the `.deb` from
the [latest release](https://github.com/adzpm/edgeemu-cli/releases/latest), then:

```sh
sudo dpkg -i edgeemu_*_linux_amd64.deb
```

**Go** (any OS with a Go toolchain):

```sh
go install github.com/adzpm/edgeemu-cli/cmd/edgeemu@latest
```

**Prebuilt binaries** for macOS, Linux and Windows (amd64/arm64) are attached to every
[release](https://github.com/adzpm/edgeemu-cli/releases). To build from source: `go build -o edgeemu ./cmd/edgeemu`.

Check that it works:

```sh
edgeemu --version
```
