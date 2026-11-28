# Inkpane Homebrew tap

```bash
brew install inkpane-app/tap/inkpane
```

Or tap once, then use the short name:

```bash
brew tap inkpane-app/tap
brew install inkpane
```

Inkpane updates itself (Sparkle), so the cask says `auto_updates true` and `brew upgrade` leaves it
alone; `brew upgrade --greedy inkpane` forces it.

`Casks/inkpane.rb` is written by Inkpane's release script for every release. Don't edit it here:
the next release overwrites it.
