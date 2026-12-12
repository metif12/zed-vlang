---
layout: default
title: Snippet reference
---

# Snippet reference

80 snippets in snippets/v.json (scope dropped, first prefix kept from the VS Code originals; the 12 veb web-framework snippets from upstream PR 608 and the 9 V-master additions live in the same file because Zed matches snippet files by language name).

| Name | Prefix | Description |
|---|---|---|
| snippet.assert | as | Code snippet for testing 'assert' |
| snippet.attribute | attr | Code snippet for an attribute list |
| snippet.break | br | Code snippet for 'break' |
| snippet.const | co | Code snippet for 'const' |
| snippet.const.multiply | cons | Code snippet for a group of 'const' declarations |
| snippet.continue | con | Code snippet for 'continue' |
| snippet.defer | def | Code snippet for 'defer' block |
| snippet.else | el | Code snippet for 'else' statement |
| snippet.elseif | elf | Code snippet for 'else if' statement |
| snippet.ensures | ens | Code snippet for an ensures postcondition |
| snippet.enum | en | Code snippet for 'enum' |
| snippet.error | err | Code snippet for returning an error |
| snippet.flag | fl | Code snippet for '#flag' |
| snippet.fn.contract | fnc | Code snippet for a function with requires/ensures contracts |
| snippet.fn.eprint | epr | Code snippet for standard based function 'eprint' |
| snippet.fn.eprintln | eprl | Code snippet for standard based function 'eprintln' |
| snippet.fn.generic | fng | Code snippet for a generic function |
| snippet.fn.init | finit | Code snippet for 'init' function |
| snippet.fn.main | fmain | Code snippet for 'main' function |
| snippet.fn.print | pr | Code snippet for standard based function 'print' |
| snippet.fn.println | prl | Code snippet for standard based function 'println' |
| snippet.for | for | Code snippet for infinite loop 'for' |
| snippet.for.index | fori | Code snippet for index loop 'for' |
| snippet.foreach | fore | Code snippet for foreach 'for' |
| snippet.foreach.index | forei | Code snippet for index based loop 'for' |
| snippet.function | fn | Code snippet for function 'fn' |
| snippet.go | go | Code snippet for concurrency 'go' |
| snippet.goto | got | Code snippet for 'goto' label |
| snippet.if | if | Code snippet for 'if' statement |
| snippet.if.compile | $i | Code snippet for compile time 'if' |
| snippet.ifelse | ie | Code snippet for 'if-else' statement |
| snippet.import | imp | Code snippet for 'import' module |
| snippet.include | inc | Code snippet for C '#include' |
| snippet.interface | inte | Code snippet for 'interface' |
| snippet.map | map | Code snippet for 'map' |
| snippet.match | ma | Code snippet for 'match' statement |
| snippet.module | mod | Code snippet for 'module' |
| snippet.none | none | Code snippet for the empty Option value |
| snippet.or | or | Code snippet for 'or' block on Option/Result |
| snippet.or.return | orer | Code snippet for propagating an error with 'or' |
| snippet.public.function | pub | Code snippet for public function 'pub fn' |
| snippet.requires | req | Code snippet for a requires precondition |
| snippet.return | ret | Code snippet for 'return' |
| snippet.spawn | sp | Code snippet for concurrency 'spawn' |
| snippet.struct | stru | Code snippet for 'struct' |
| snippet.struct.generic | strug | Code snippet for a generic struct |
| snippet.test.fn | test | Code snippet for a test function |
| snippet.type | ty | Code snippet for 'type' definition |
| snippet.type.bool | bool | Code snippet for Boolean |
| snippet.type.u8 | u8 | Code snippet for Unsigned 8-bit Integer |
| snippet.type.byteptr | bptr | Code snippet for Byte* |
| snippet.type.charptr | cptr | Code snippet for char* |
| snippet.type.f32 | float32 | Code snippet for 32-bit FloatingPoint |
| snippet.type.f64 | float64 | Code snippet for 64-bit FloatingPoint |
| snippet.type.i16 | int16 | Code snippet for Signed 16-bit Integer |
| snippet.type.i128 | int128 | Code snippet for Signed 128-bit Integer |
| snippet.type.i64 | int64 | Code snippet for Signed 64-bit Integer |
| snippet.type.i8 | int8 | Code snippet for Signed 8-bit Integer |
| snippet.type.int | int | Code snippet for Signed 32-bit Integer |
| snippet.type.rune | rune | Code snippet for a Unicode code point |
| snippet.type.string | str | Code snippet for String |
| snippet.type.u16 | u16 | Code snippet for Unsigned 16-bit Integer |
| snippet.type.u128 | uint128 | Code snippet for Unsigned 128-bit Integer |
| snippet.type.u32 | u32 | Code snippet for Unsigned 32-bit Integer |
| snippet.type.u64 | u64 | Code snippet for Unsigned 64-bit Integer |
| snippet.type.voidptr | vptr | Code snippet for void* |
| snippet.unimpl | unimpl | Code snippet for unimplemented 'assert' |
| snippet.unreach | unreach | Code snippet for unreachable 'assert' |
| snippet.veb.app | vapp | Code snippet for veb app skeleton with Context, App and veb.run |
| snippet.veb.controller | vctl | Code snippet for veb controller registration |
| snippet.veb.get | vget | Code snippet for veb GET route handler |
| snippet.veb.json | vjsn | Code snippet for veb JSON result return with ctx.json |
| snippet.veb.middleware | vmid | Code snippet for veb middleware handler registered with app.use |
| snippet.veb.param | vpar | Code snippet for veb route with a path parameter |
| snippet.veb.post | vpst | Code snippet for veb POST route handler with path |
| snippet.veb.query.form | vctx | Code snippet for veb Context query and form access |
| snippet.veb.tmpl | vtml | Code snippet for veb $veb.html() template embed |
| snippet.veb.tmpl.for | vfor | Code snippet for veb template @for directive |
| snippet.veb.tmpl.if | vif | Code snippet for veb template @if directive |
| snippet.veb.tmpl.include | vinc | Code snippet for veb template @include directive |

## VSS (ui2 stylesheet)

`.vss` files are mapped to Zed's built-in CSS grammar by `languages/vss/config.toml`; 5 snippets live in `snippets/vss.json`:

| Name | Prefix | Description |
|---|---|---|
| VSS Variable | @var | Declare a stylesheet variable |
| VSS Light/Dark | lightdark | Light/dark variable blocks |
| VSS Media Query | @media | Responsive media query |
| VSS Container Query | @container | Container query |
| VSS Rule | rule | Stylesheet rule |
