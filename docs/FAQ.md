# FAQ

**Why do I get exactly 100 results?**
That is the site's own cap on search. Narrow the query, limit it to one console with `-s`, or use `dump` — it reads the
browse pages, which have no cap.

**Why is the first Tab completion after `-s` slow?**
The console list is fetched once and cached for 24 hours. The first completion fills the cache (up to 3 seconds); every
one after that is instant.

**Can this download ROMs?**
No. There is no download command, on purpose — see the [disclaimer](DISCLAIMER.md). The `url` field is plain text; opening
it is your own call.

**A full dump is slow. Can I speed it up?**
The pauses are deliberate politeness towards the site (`-d 150ms` by default). You can lower them (`-d 50ms`), but
please don't hammer the site — the data doesn't change that often.
