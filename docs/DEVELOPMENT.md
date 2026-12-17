# Development

Common tasks live in the [Taskfile](https://taskfile.dev) (`brew install go-task golangci-lint goreleaser`). CI runs
with pinned tool versions — task 3.54.0, golangci-lint 2.15.0, goreleaser 2.20.2 (see the workflow `env` blocks); keep
local tools reasonably close to those.

```sh
task build        # build with the version stamped from git
task check        # full gate: fmt, vet, lint, tests (also runs in CI)
task test         # tests only
task snapshot     # local goreleaser dry run
task --list       # everything else
```

Project layout: `cmd/edgeemu` is the entry point; everything else is in `internal/`
(`client` — HTTP + parsing, `cache` — systems cache, `render` — output formats, `completion` — shell completion, `app` —
CLI wiring).
