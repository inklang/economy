# ink.economy

A single-currency economy system for [inklang](https://github.com/inklang/inklang) servers.

## Installing

```bash
# Requires inklang server plugin (inklang/inklang) to be installed first
quill add ink.economy
```

Or download and extract the tarball to your project's `packages/` directory.

## API

Functions available in any Ink script after installing:

```ink
eco_balance("Steve")       // -> Int
eco_give("Steve", 100)     // -> Int (new balance)
eco_take("Steve", 50)      // -> Int (clamped to 0)
eco_set("Steve", 500)      // -> Int
eco_transfer("A", "B", 25) // -> Boolean (false if insufficient funds)
eco_top(5)                 // -> [["Steve", 500], ...]
```

## How It Works

`ink.economy` is a [quill](https://github.com/inklang/quill) package that provides:

- **Economy functions** — `eco_*` functions registered as global callables
- **SQLite-backed accounts** — Player accounts stored in `economy.db`

The `eco_*` functions are implemented in the inklang server plugin and registered at runtime via the `InkRuntimePackage` interface.

## Package Structure

```
ink.economy/
├── ink-package.toml      # Quill package manifest
├── src/
│   └── grammar.ts       # Grammar extension (economy keyword)
├── dist/
│   ├── grammar.ir.json  # Compiled grammar
│   └── scripts/          # Compiled Ink scripts
└── scripts/
    └── main.ink         # Entry script
```

## Publishing

Published to the lectern registry. See [inklang/lectern](https://github.com/inklang/lectern) for the package manager.
