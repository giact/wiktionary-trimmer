# wiktionary-trimmer

Dev Container to trim a full English Wiktionary ZIM archive down to a single language, using [wiktionary-zim-trimmer](https://github.com/openzim) and [zim-tools](https://github.com/openzim/zim-tools).

## Requirements

- A per-language `.toml` config file (e.g. [finnish.toml](finnish.toml)) describing which languages/sections to keep.  
Two language config files are provided: [finnish.toml](finnish.toml) and [italian.toml](italian.toml)
- A source Wiktionary ZIM archive to trim (e.g. `wiktionary_en_all_nopic_2026-05.zim`).  
You can find them on: https://browse.library.kiwix.org/#lang=eng&category=wiktionary

## `trim.bash`

```
./trim.bash CONFIG_TOML SOURCE_ZIM
```

| Argument      | Description                                              | Example                                |
|---------------|------------------------------------------------------------|-----------------------------------------|
| `CONFIG_TOML` | Trimmer options file, must end in `.toml`                  | `finnish.toml`                          |
| `SOURCE_ZIM`  | Input ZIM archive to trim, must end in `.zim`               | `wiktionary_en_all_nopic_2026-05.zim`   |

### What it does

1. Runs `wiktionary-zim-trimmer trim` against `SOURCE_ZIM` using the rules in `CONFIG_TOML`, writing:
   - a log file: `<language>.log`
   - a trimmed archive: `<source-basename>-<language>-trimmed.zim`
2. Runs `zimrecreate` (via Docker) on the trimmed archive to compact it into the final archive: `<source-basename>-<language>.zim`

### Example

```
./trim.bash finnish.toml wiktionary_en_all_nopic_2026-05.zim
```

This produces:
- `finnish.log` — trim log
- `wiktionary_en_all_nopic_2026-05-finnish-trimmed.zim` — intermediate trimmed archive
- `wiktionary_en_all_nopic_2026-05-finnish.zim` — final, recreated archive

Trimming Italian instead just swaps the config file:

```
./trim.bash italian.toml wiktionary_en_all_nopic_2026-05.zim
```
