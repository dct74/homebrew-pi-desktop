# homebrew-pi-desktop

Homebrew tap for **Pi Desk**, a native SwiftUI desktop front-end for the
[Pi coding agent](https://github.com/earendil-works/pi) CLI.

The earlier Tauri-based app (`pi-desktop`) has been retired and its cask removed from this
tap. If you still have it installed, remove it with:

```bash
brew uninstall --cask pi-desktop
```

## Install

```bash
brew tap dct74/pi-desktop
brew trust dct74/pi-desktop        # Homebrew 7 requires trusting third-party taps
brew install --cask pi-desk
```

Upgrade after a new release:

```bash
brew upgrade --cask pi-desk
```

Uninstall:

```bash
brew uninstall --cask pi-desk
```

## Notes

- Apple Silicon only (the release workflow builds on an arm64 machine).
- The build is unsigned, so the cask clears the quarantine flag on install;
  if you download the `.dmg` manually, run `xattr -cr "/Applications/Pi Desk.app"`.
- Requires the `pi` CLI, which the app drives over `pi --mode rpc`:
  `npm install -g @earendil-works/pi-coding-agent`
- Sessions, extensions, skills and credentials live in `~/.pi/agent` and are
  shared with the terminal CLI.
