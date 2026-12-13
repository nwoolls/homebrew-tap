# Homebrew tap

Casks for [Mailboat](https://getmailboat.app/), a desktop client for Gmail.

```sh
brew install nwoolls/tap/mailboat
```

Mailboat updates itself after it's installed, so `brew upgrade` leaves it
alone unless you pass `--greedy`.

The cask follows stable releases only. A workflow in this repository checks
for a new release every six hours, tests the updated cask and commits it.
Betas are on Mailboat's own Beta update channel (Settings → Updates).
