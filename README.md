# kasbuunk's Homebrew tap

Personal [Homebrew](https://brew.sh) tap.

## Casks

### Pokémon SRM Editor

Free, open-source save editor for Pokémon Red/Blue/Yellow (Gen 1)
`.srm`/`.sav` files — <https://github.com/kasbuunk/pokemon>

```sh
brew install --cask --no-quarantine kasbuunk/tap/pokemon-srm-editor
```

`--no-quarantine` is recommended because the app is ad-hoc signed, not
notarized by Apple (notarization requires a paid developer account). The
app is open source and every release is built by a public GitHub Actions
run traceable to its tag; downloads can be verified against the release's
`SHA256SUMS.txt`. Without `--no-quarantine`, the first launch needs
right-click → Open → Open.

Upgrade with:

```sh
brew upgrade --cask pokemon-srm-editor
```
