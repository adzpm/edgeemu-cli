# Commands

## `search` — find ROMs

```
edgeemu search [flags] <query>
```

Searches the site and prints what it finds. The words of the query can go anywhere in the title.

| Flag            | What it does                                             | Default      |
|-----------------|----------------------------------------------------------|--------------|
| `-s, --system`  | Search one console only ([IDs](#systems--list-consoles)) | all consoles |
| `-l, --limit`   | Show at most N results                                   | all          |
| `-c, --columns` | Show only these [fields](REFERENCE.md#columns)                       | all fields   |
| `-f, --format`  | Output [format](REFERENCE.md#formats)                                | `list`       |

Examples:

```sh
edgeemu search sonic -s sega-genesis -l 5     # top 5 Sonic games on Genesis
edgeemu search sonic -c name,hash             # names and hashes only
edgeemu search sonic -f json                  # JSON for scripts
```

> The site returns **at most 100 results per query**. If you hit exactly 100, narrow the query,
> add `-s`, or use [`dump`](#dump--export-the-full-index) — it has no such cap.

## `systems` — list consoles

```
edgeemu systems [flags]
```

Prints every console the site knows, with the ID you pass to `-s`:

```
01. Atari 2600                          · id: atari-2600
02. Atari 5200                          · id: atari-5200
...
```

| Flag            | What it does                                    | Default |
|-----------------|-------------------------------------------------|---------|
| `-f, --format`  | Output [format](REFERENCE.md#formats)                       | `list`  |
| `-r, --refresh` | Re-download the list instead of using the cache | off     |

The list changes rarely, so it is cached for 24 hours (`~/Library/Caches/edgeemu` on macOS, `~/.cache/edgeemu` on
Linux). The cache also powers instant Tab completion.

## `dump` — export the full index

```
edgeemu dump [flags]
```

Exports the **entire** catalog — every game of every console (or just one via `-s`) — in one file:

```sh
edgeemu dump -s sega-genesis -f csv > genesis.csv     # one console (~4 seconds)
edgeemu dump -f json > edgeemu.json                   # the whole site (~50 consoles, takes minutes)
```

| Flag            | What it does                                       | Default      |
|-----------------|----------------------------------------------------|--------------|
| `-s, --system`  | Dump one console only                              | all consoles |
| `-c, --columns` | Export only these [fields](REFERENCE.md#columns)               | all fields   |
| `-f, --format`  | Output [format](REFERENCE.md#formats)                          | `list`       |
| `-d, --delay`   | Pause between requests, to stay polite to the site | `150ms`      |

While it runs, a progress bar per console is drawn on stderr — so `> file.json` captures only the data:

```
[09/48] colecovision         [████████████████████████] 100% · ✓ · 197 entries
[10/48] commodore-64         [██████████░░░░░░░░░░░░░░]  40% · h · 1502 entries
```

How it works: unlike `search`, `dump` walks the site's public per-letter browse pages (`/browse/<system>/<letter>`),
which are not capped at 100 entries. A full dump makes ~27 requests per console.

## `install-completion` — enable Tab hints

```
edgeemu install-completion [zsh|bash|fish]
```

One-time setup: adds a completion hook to your shell config (detects the shell from `$SHELL` if not named). Restart the
terminal afterwards. Then the Tab key completes:

- commands and flags,
- console IDs after `-s` (instantly, from the cache),
- field IDs after `-c` and formats after `-f`.

Running it twice is safe — it detects an existing install. To print the raw completion script instead, use
`edgeemu completion <shell>`.
