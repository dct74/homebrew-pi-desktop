# homebrew-pi-desktop

Homebrew tap for **Pi Desktop**, a desktop shell for the [Pi coding agent](https://github.com/earendil-works/pi)
CLI. This tap ships the community fork at [dct74/pi-desktop](https://github.com/dct74/pi-desktop),
which is based on [gustavonline/pi-desktop](https://github.com/gustavonline/pi-desktop).

## Install

```bash
brew tap dct74/pi-desktop
brew trust dct74/pi-desktop        # Homebrew 7 requires trusting third-party taps
brew install --cask pi-desktop
```

Upgrade after a new release:

```bash
brew upgrade --cask pi-desktop
```

Uninstall:

```bash
brew uninstall --cask pi-desktop
```

## Notes

- Apple Silicon only for now (the release workflow builds on an arm64 machine).
- The build is unsigned, so the cask clears the quarantine flag on install;
  if you download the `.dmg` manually, run `xattr -cr "/Applications/Pi Desktop.app"`.
- Requires the `pi` CLI, which the app drives over `pi --mode rpc`:
  `npm install -g @earendil-works/pi-coding-agent`
- Sessions, extensions, skills and credentials live in `~/.pi/agent` and are
  shared with the terminal CLI.
