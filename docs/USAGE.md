# Usage

Three commands cover 90% of everyday use.

**1. Find a game** (searches every console at once):

```sh
edgeemu search "chrono trigger"
```

```
1. Chrono Trigger (USA)
   system: Super NES (SNES) · size: 2.93m · unpacked: 4.00m · dls: 1018 · hash: 2D206BF7
   https://edgeemu.net/[...]/[...].zip
2. Chrono Trigger (Japan)
   ...
```

**2. See which consoles exist** (their IDs go into the `-s` flag):

```sh
edgeemu systems
```

```
01. Atari 2600                          · id: atari-2600
02. Atari 5200                          · id: atari-5200
...
48. Watara Supervision                  · id: watara-supervision
```

**3. Search one console only:**

```sh
edgeemu search sonic -s sega-genesis
```

That's it. Everything else — output formats, field selection, full exports — is described in [Commands](COMMANDS.md) and the [Reference](REFERENCE.md).
