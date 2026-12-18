# jesusoterogomez/tap

Homebrew formulae by Jesús Otero.

## rexmd

[rexmd](https://github.com/jesusoterogomez/rexmd) is a fast Markdown viewer for Rex terminal panes. It needs macOS 14
or later, and installs prebuilt for Apple silicon and Intel Macs.

```sh
brew install jesusoterogomez/tap/rexmd
rexmd setup
```

Run `rexmd setup` once from a Rex pane. `brew upgrade rexmd` updates it, and `rexmd doctor` checks the installation.

To remove it, run `rexmd uninstall`, then `brew uninstall rexmd`.

## Maintaining

`Formula/rexmd.rb` is written by `scripts/release.sh VERSION` in the rexmd repository, as `.build/dist/rexmd.rb`, with
the release tarball's sha256. Copy it here after the GitHub release is published, rather than editing it by hand.
