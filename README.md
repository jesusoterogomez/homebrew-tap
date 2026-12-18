# jesusoterogomez/tap

A Homebrew tap for my command-line tools.

```sh
brew install jesusoterogomez/tap/<formula>
```

## Formulae

| Formula | What it is | Install |
| --- | --- | --- |
| [rexmd](https://github.com/jesusoterogomez/rexmd) | A fast and beautiful Markdown viewer for Rex | `brew install jesusoterogomez/tap/rexmd`, then `rexmd setup` from a Rex pane |

`brew upgrade` keeps them current. Each tool's own repository has its documentation.

## Maintaining

Each formula in `Formula/` is written by its tool's release workflow when a version is tagged, as a signed commit. Don't
edit a formula by hand; release a new version instead.
