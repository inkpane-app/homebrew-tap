# Inkpane Homebrew tap

```bash
brew install inkpane-app/tap/inkpane
```

Naming the cask in full also trusts it (Homebrew 5 and later load casks only from taps you
trust). To use the short name instead, tap and trust the tap once:

```bash
brew tap inkpane-app/tap
brew trust inkpane-app/tap
brew install inkpane
```

Inkpane updates itself (Sparkle), so the cask says `auto_updates true` and `brew upgrade` leaves it
alone; `brew upgrade --greedy inkpane` forces it.

`Casks/inkpane.rb` is written by Inkpane's release script for every release. Don't edit it here:
the next release overwrites it.
