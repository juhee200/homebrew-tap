# juhee200/homebrew-tap

Personal Homebrew tap for macOS menu bar apps by [@juhee200](https://github.com/juhee200).

## Casks

### SnowPals

[SnowPals](https://github.com/juhee200/snow-pals) — Falling snow and walking desktop pals on your macOS windows.

```bash
brew install --cask juhee200/tap/snowpals
```

- **Upgrade**: `brew upgrade --cask snowpals`
- **Uninstall**: `brew uninstall --cask snowpals` (add `--zap` to also remove preferences and custom characters)

### Review Owl

[Review Owl](https://github.com/juhee200/review-owl) — Menu bar app that reviews your pull requests using local Claude Code or Codex.

```bash
brew install --cask juhee200/tap/review-owl
```

- **Upgrade**: `brew upgrade --cask review-owl`
- **Uninstall**: `brew uninstall --cask review-owl` (add `--zap` to also remove settings and review history)

> Previously named `pr-ai-reviewer` up to v0.5.0. See the [Review Owl README](https://github.com/juhee200/review-owl) for migration notes.

## Homebrew 7+ Trust Note

On Homebrew 7 and later, third-party taps must be trusted once before installing:

```bash
brew trust juhee200/tap
```
