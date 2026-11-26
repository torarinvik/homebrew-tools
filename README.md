# torarinvik/tools

Homebrew tap for my projects.

```sh
brew tap torarinvik/tools
brew install elisapkg
```

| Formula | Project |
| --- | --- |
| `elisapkg` | [elisa-pkg](https://github.com/torarinvik/elisa-pkg), the Elisa package manager (macOS arm64) |

## Releasing a new elisapkg

Build `elisapkg`, then:

```sh
scripts/release-elisapkg.sh 0.1.0 /path/to/build/elisapkg
git commit -am "elisapkg 0.1.0" && git push
```
