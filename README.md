# homebrew-tap

Homebrew tap for [zmac](https://48k.ca/zmac.html), a Z-80 macro cross-assembler.

## Install

```sh
brew install sperano/tap/zmac
```

(`sperano/tap` resolves to this repo, `github.com/sperano/homebrew-tap`.)

Or without tapping first:

```sh
brew tap sperano/tap
brew install zmac
```

## Publishing this tap

This directory must become a repo named **`homebrew-zmac`** or **`homebrew-tap`**
(the `homebrew-` prefix is what lets `brew tap sperano/tap` find it):

```sh
cd homebrew-tap
git init && git add . && git commit -m "zmac formula"
gh repo create sperano/homebrew-tap --public --source=. --push
```

## Local test before publishing

```sh
brew install --build-from-source --verbose ./Formula/zmac.rb
brew test zmac
brew audit --strict --new zmac   # after it's in a tap
```

## Updating to a newer commit

Upstream tags nothing, so pin a new commit by editing `Formula/zmac.rb`:

1. Set `url` to `.../archive/<new-sha>.tar.gz` and bump `version` to the
   commit date (`YYYY.MM.DD`).
2. Refresh the checksum:
   ```sh
   curl -sL https://github.com/gp48k/zmac/archive/<new-sha>.tar.gz | shasum -a 256
   ```
