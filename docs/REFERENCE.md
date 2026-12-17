# Reference

## Flags

All flags at a glance:

| Flag            | Commands              | Description                             |
|-----------------|-----------------------|-----------------------------------------|
| `-s, --system`  | search, dump          | Console to use (default: all)           |
| `-l, --limit`   | search                | Max results to show                     |
| `-c, --columns` | search, dump          | Fields to show, see [Columns](#columns) |
| `-f, --format`  | search, dump, systems | Output format, see [Formats](#formats)  |
| `-d, --delay`   | dump                  | Pause between requests (default: 150ms) |
| `-r, --refresh` | systems               | Bypass the cache and refetch            |

## Columns

Fields available for `-c/--columns`, in their display order:

| ID         | Description                     | Example                               |
|------------|---------------------------------|---------------------------------------|
| `name`     | ROM title as listed on the site | `Sonic The Hedgehog (USA, Europe)`    |
| `system`   | Console / platform              | `Sega Mega Drive / Genesis`           |
| `size`     | Download (archive) size         | `377.87k`                             |
| `unpacked` | Unpacked ROM size               | `512.00k`                             |
| `dls`      | Download counter                | `588`                                 |
| `hash`     | CRC hash of the ROM             | `F9394E97`                            |
| `url`      | Direct download link            | `https://edgeemu.net/[...]/[...].zip` |

Every field is shown by default; `-c` narrows the set. The selection applies to **every** output format:
in `json`, `yaml`, `xml` and `csv` the field IDs become the keys (or the CSV header), and only the selected fields are
encoded.

```sh
edgeemu search sonic -c name,hash             # just names and hashes
edgeemu search sonic -c url -f csv            # a plain list of links
```

## Formats

Values for `-f/--format`, accepted by `search`, `dump` and `systems`:

| ID     | Description                                                                            |
|--------|----------------------------------------------------------------------------------------|
| `list` | Human-readable list (default): numbered names, fields on one line, URL on its own line |
| `json` | Indented JSON array                                                                    |
| `yaml` | YAML sequence                                                                          |
| `xml`  | XML document rooted at `<roms>` / `<systems>`                                          |
| `csv`  | Comma-separated values with a header row                                               |

```sh
edgeemu search sonic -f json -c name,dls      # [{"name": "...", "dls": 588}, ...]
edgeemu systems -f yaml                       # - id: atari-2600 ...
```

An empty result encodes as an empty list (`[]`, `<roms></roms>`, or a lone CSV header) — never as `null`.
