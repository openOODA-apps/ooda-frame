# `ooda-frame` · [CLI] [Frame]

Universal low-token AI-morphed native viewport hosting pinnable `.oot` frame definitions.

## Scope & Boundary
- **OWNS**: `.oot` frame runtime (`run`, `render`, `morph`, `pin`, `unpin`, `pins`) and built-in frame slugs.
- **DELEGATES**: `ooda-standard` (filesystem, process, FFI, theme).
- **BOUNDARY**: `standalone-app` (zero `openOODA` required; XDG/`%APPDATA%` state; decoupled binary)

## Quickstart
```sh
./ooda-frame --help  # or download from install@hub; optional: ooda install ooda-frame
ooda-frame pins
ooda-frame run frames/calculator.oot
ooda frame --help  # or: ooda-frame --help
```

## Verify, Targets & Security
```sh
make verify && make build && make test && make det
```
- **Targets**: `openooda,linux,windows` (`linux` static `0 NEEDED`/`0 INTERP`; `windows` PE32+ CUI `.exe` Subsystem=3)
- **Capabilities (`CapReg64`)**: `FsRead,FsWrite,Fs,Process,Env,Ffi`
- **Purity**: `pure .oo` (`x86_64-openooda`, `--forbid-recursion`)
- **Manifest**: [`ooda.pkg`](ooda.pkg) · **Docs**: [`AGENTS.md`](AGENTS.md)
- **Links**: [openooda.org](https://openooda.org) · [Issues](https://github.com/openOODA/openOODA/issues)
- **License**: [Apache-2.0](https://github.com/openOODA/openOODA/blob/master/LICENSE)
