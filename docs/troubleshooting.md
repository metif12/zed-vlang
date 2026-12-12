---
layout: default
title: Troubleshooting
---

# Troubleshooting

All errors below were observed verbatim during verified installs
(`zed: open log`). Each names its own fix.

## The palette or dialog does not respond

Three environment gotchas, all measured: a fresh folder first triggers
Zed's Unrecognized Project / Restricted Mode modal — accept Trust before
opening the palette. The folder dialog's Select Folder button must be
clicked — Enter only navigates. And the palette shortcut follows your
`base_keymap` (JetBrains maps it to Ctrl+Shift+A, not Ctrl+Shift+P);
typing with a non-Latin keyboard layout lands in the editor instead of
the palette, so switch to English first. Tasks also need a folder
worktree: opening a lone file roots the worktree at that file and
`task: spawn` shows `No matches` — open the folder instead.

## `failed to fetch revision <sha>`

```text
ERROR [crates/extension_host/src/extension_host.rs:1182] compiling grammar 'v':
  failed to fetch revision ed235d6c43c9 in directory "…\grammars\v"
ERROR [extensions_ui] Failed to install dev extension: compiling grammar 'v'
```

Zed fetches the grammar `rev` by exact hash; a 12-character prefix does
not resolve. Fix: pin the full 40-character commit SHA in
`extension.toml`:

```toml
[grammars.v]
repository = "https://github.com/undivisible/tree-sitter-v"
rev = "ed235d6c43c9e29ebcabe8c237cc6823599201c5"
```

## `Invalid node type "builtin_type"`

```text
ERROR [language::language_registry] failed to load language V:
Error loading highlights query
Caused by:
    Query error at 24:3. Invalid node type "builtin_type"
```

The pinned grammar's `grammar.js` defines `builtin_type`, but its
checked-in generated parser (`src/parser.c`, `src/node-types.json`) predates
the rule — and Zed builds from the checked-in parser. Fix: do not reference
the node in `languages/v/highlights.scm` (builtin types still highlight as
`@type` via `type_identifier`).

## `Impossible pattern` in an outline query

```text
ERROR [language::language_registry] failed to load language V:
Error loading outline query
Caused by:
    Query error at 13:3. Impossible pattern:
      name: (generic_type) @name) @item
```

One impossible pattern fails the **whole** language load (highlighting,
VLS and snippets all go dark). Fix: only use field/type combinations the
pinned parser's `src/node-types.json` actually allows — here the interface
`name:` field allows only `type_identifier`.

## Tasks file rejected

```text
ERROR [project_settings] Failed to set local tasks in ".zed\tasks.json":
"Failed to parse tasks file content as a JSON array:
 invalid type: map, expected a sequence at line 1 column 0"
```

`.zed/tasks.json` must contain a JSON **array** of task objects, not a bare
object. (A file saved with a UTF-8 BOM fails differently —
`expected value at line 1 column 1` — so save it BOM-free.)

## `vls not found on PATH`

The extension resolves VLS via `worktree.which("vls")` and reports a clear
error otherwise. Fix: run `v ls --install`, confirm `vls --version`, and
(re)launch Zed from a shell where `vls` resolves.

## Benign: `working directory 'grammars\v' not indexed`

```text
ERROR [crates/worktree/src/worktree.rs:3600] working directory `grammars\v` not indexed
```

Appears during every successful build; the build still finishes
(`finished compiling extension … in ~4s`). Safe to ignore.

## Snippets listed twice after repeated reinstalls

After several `install dev extension` rounds without restarting Zed, a
completion menu may show each snippet row twice. Fully quit Zed and reopen:
with a clean restart every snippet is listed exactly once (verified for
`fn` and `vapp`). This is Zed session state, not extension data — the
registered set is correct.

## `No extension manifest found for extension X`

The folder dialog was pointed at the wrong level: Zed needs the folder
that directly contains `extension.toml`. With a release zip, that is the
folder you extracted into (not an outer wrapper, not `src/`).

## `failed to retrieve the wasm32-wasip2 target libdir`

```text
ERROR [extensions_ui] Failed to install dev extension: compiling Rust extension
    failed to retrieve the `wasm32-wasip2` target libdir: error: rustup
    could not choose a version of rustc to run, because one wasn't
    specified explicitly, and no default is configured.
```

Zed found a `rustup` whose home holds no toolchain and no default (e.g. a
package manager's rustup exporting an empty `RUSTUP_HOME`). Fix: point
`RUSTUP_HOME` at the home that holds your toolchain (or run
`rustup default stable` there), add both wasm targets
(`rustup target add wasm32-wasip1 wasm32-wasip2`), and confirm
`rustup target list --installed` lists them before retrying.

## `v run` fails with tcc/GC errors

` tcc: error: unresolved reference to 'GC_MALLOC_UNCOLLECTABLE'` (plus a gcc
fallback failing for missing `make`) is the V toolchain on that machine,
not this extension — `v -gc none run` works around it.

## VLS 0.3 is not a drop-in upgrade

The GitHub VLS tag `0.3` (newer than the `VLS 0.0.3` that `v ls --install`
provides) was measured side-by-side and does not work with current V:

- its source uses a removed `pref` API, so it does not compile with
  V 0.5.2 — it needs its era-pinned compiler;
- hover/definition shell out to `v`, so without `VLS_V_COMMAND` pointing
  at that pinned compiler, hover answers `null`;
- it has no `--version` flag (it reports version `0.0.2` in the LSP
  `initialize` response instead).

Stay on `0.0.3` with current V.

## Go-to-definition / rename do nothing

```text
vls: the configured V compiler cannot serve completion, hover, signature
help, or go to definition, because its V1 compatibility compiler is
missing… Diagnostics and formatting are unaffected.
```

Those features need V's V1 compatibility compiler, which needs `make` on
`PATH`. Without it the server says so explicitly; diagnostics and hover
keep working regardless. Rename and code actions were likewise never
observed working without it.

## `Error during workspace diagnostics pull`

```text
ERROR … failed to deserialize response … WorkspaceDiagnosticReportResult
```

Log noise: VLS answers workspace pull diagnostics with `[]`, which Zed
rejects. Push diagnostics (squiggles, panel, hover popups) are unaffected
— safe to ignore.

## Format Document / format on save changes nothing

VLS advertises `documentFormattingProvider`, but the capability is inert: driven directly over JSON-RPC it
answers `[]` for every input, including grossly mis-indented files and
files with syntax errors, and it does so with a working `v` on `PATH`
(six cases, all empty). A proxy placed as `v.exe` on `PATH` recorded the
call it makes before giving up:

```text
argv: [fmt] [-inprocess] [-w] <tempdir>\vls_fmt_<pid>_<ts>_1_<name>.v
```

The failure is swallowed: that log line is debug-only, so nothing reaches
the Zed log and the response is just `[]`.

Use Zed's external formatter instead — measured working on 1.24.2, in
your `settings.json`:

```json
{
  "languages": {
    "V": {
      "format_on_save": "on",
      "formatter": { "external": { "command": "v", "arguments": ["fmt", "-"] } }
    }
  }
}
```

`v fmt -` reads the buffer on stdin and writes formatted V on stdout
(exit 0, empty stderr), which is exactly the contract Zed expects.
Verified: `Ctrl-Alt-L` (`editor: format`) rewrote a mis-formatted file
byte-identically to `v fmt -`, and `Ctrl+S` alone formatted and saved
one. Two traps: on 1.24.2 a legacy per-language block (`"V": { … }` at
the top level) is **silently ignored** — no warning at all — so use
`"languages"`; and if you set `autosave` to anything but `off`, Zed
ignores `format_on_save`.

## Every V build fails with a GC error

```text
warning: implicit tcc could not be used for this build (tcc: error:
unresolved reference to 'GC_MALLOC_UNCOLLECTABLE'), regenerating it
with gcc.exe
C compilation error (from gcc.exe):
src.c:1374:19: error: implicit declaration of function
'GC_MALLOC_UNCOLLECTABLE' [-Wimplicit-function-declaration]
```

This is V, not Zed: the generated `src.c` is emitted without the
declarations for the GC runtime and the unhandled-exception setter, so
every C build fails — `v fmt`, `v build`, `v run` — with tcc and with
gcc alike, and even after clearing the `v_0` build cache. VLS keeps
working because its diagnostics come from its own parser, not from a C
build. A V 0.5.2 *release* build formats the same file correctly on the
same machine, so compare with a release build before suspecting your C
toolchain; a V checkout whose C generation is broken this way needs a
different V (or a fix upstream).

## VLS not found on PATH

The extension resolves `vls` from `PATH`. If Zed reports `no vls on
PATH`, install VLS with the toolchain (`v ls --install`) and launch
Zed from a shell where `vls` resolves, so the extension inherits that
`PATH`. A custom build is respected as long as its `vls` is first on
`PATH`.

## Dev extension fails to instantiate: WASI version mismatch

Building the extension with the newest Rust can produce a wasm component
that Zed refuses to load:

```text
failed to instantiate wasm extension: component imports instance
`wasi:cli/exit@0.2.12`, but a matching implementation was not found in the
linker: instance export `exit-with-code` has the wrong type: function
implementation is missing
```

Zed 1.13.2 implements WASI 0.2.6; Rust 1.100's `wasm32-wasip2` std imports
WASI 0.2.12. Build with the Rust version Zed 1.13.2 pins in its own
`rust-toolchain.toml` (1.95.0):

```sh
rustup toolchain install 1.95.0 --profile minimal --target wasm32-wasip2
cargo +1.95.0 build --release --target wasm32-wasip2
```

`wasm32-wasip1` is not a substitute: it produces a core module, and Zed
expects a component (`attempted to parse a wasm module with a component
parser`).

## MCP context servers time out on a large workspace

```text
cancelled csp request task for "initialize" id 0 which took over 60s
v context server failed to start: Context server request timeout
vls context server failed to start: Context server request timeout
```

Both optional MCP context servers do work: measured in a small directory,
`v mcp serve --read-only` answers `initialize` and `vls --mcp` answers
too. Zed's default MCP request timeout is 60 seconds
(`context_server_timeout`, default 60), and indexing a large workspace can
exceed it. Raise it in your `settings.json`:

```json
{
  "context_server_timeout": 300
}
```

The VLS language server and syntax highlighting do not depend on these
context servers; they are the agent-facing `v mcp serve` and `vls --mcp`
endpoints only.
