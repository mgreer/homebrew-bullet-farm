# homebrew-bullet-farm

The Homebrew tap for [Bullet Farm](https://github.com/mgreer/bullet-farm), which turns Linear issues into reviewed pull requests with Claude Code, on your own Mac.

```bash
brew install mgreer/bullet-farm/bullet-farm
```

Then set a project up in the browser:

```bash
factory setup
```

The formula installs a release of Bullet Farm and puts `factory` on your PATH. It does not install Claude Code. After `brew upgrade bullet-farm`, run `factory upgrade` to reinstall the gate, dashboard and board sync from the new version. The setup guide is in the [Bullet Farm repository](https://github.com/mgreer/bullet-farm/blob/main/docs/factory/setup.md).

Licensed under the MIT License (see `LICENSE`).
