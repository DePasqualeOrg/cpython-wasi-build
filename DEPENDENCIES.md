# Bundled dependencies

The release build statically links the following libraries into CPython and unpacks the listed universal wheels into `site-packages`. The build verifies every source archive and wheel before use and does not execute wheel build or installation code.

| Dependency | Version | Artifact digest | License | Purpose |
|---|---:|---|---|---|
| zlib | 1.4 | SHA-256 `02dd159783677a749c04adbdd02b55b8a2bcc7e054f51b76b549199a916ad584` | zlib | `zlib`, `gzip`, and ZIP/DEFLATE support |
| bzip2 | 1.0.8 | SHA-512 `083f5e675d73f3233c7930ebe20425a533feedeaaa9d8cc86831312a6581cefbe6ed0d08d2fa89be81082f2a5abdabca8b3c080bf97218a1bd59dc118a30b9f3` | bzip2 | `bz2` support |
| XZ Utils/liblzma | 5.8.5 | SHA-256 `753b33d20371fc0765e202763ef7771000b255fcb0b73951cf8c2baa86be47d2` | 0BSD | `lzma` and XZ support |
| SQLite | 3.55.0 | SHA3-256 `21ba795069fe2197759d1622c281c299e1953c6640c327bc5604e2b0a8367a27` | Public domain | `sqlite3` persistence within WASI preopens |
| tzdata | 2026.6 | SHA-256 `0a10eec6e13ef16b627fabed9a5f2ba61a62b1c67f327305f4e7e412a70b4aec` | Apache-2.0 | IANA time-zone fallback for `zoneinfo` |
| packaging | 26.4 | SHA-256 `81383611a09c1bc0b08b76e0fd5829d7c6824c65b27a6aee339da133f4233ea2` | Apache-2.0 OR BSD-2-Clause | Version, requirement, marker, and metadata parsing |
| python-dateutil | 4.0.0 | SHA-256 `a5e246f79eb80475e691bf93862cead98decd8a498cf53ba0516fcdc0f50dc1c` | BSD-3-Clause | Date parsing, recurrence, and calendar arithmetic |
| six | 1.17.0 | SHA-256 `4721f391ed90541fddacab5acf947aa0d3dc7d27b2e1e8eda2be8970586c3274` | MIT | Kept for scripts that import it |

SQLite uses its upstream Unix VFS. The runtime must expose the database directory through a writable WASI preopen. The build is single-threaded (`SQLITE_THREADSAFE=0`), matching the single-threaded CPython WASI runtime, and disables loadable SQLite extensions.
