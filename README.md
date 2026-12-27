# homebrew-lumicore

Homebrew tap for [Lumicore](https://github.com/andyshinn/lumicore), firmware for LED controllers with an ESP32.

| Program | Install | Status |
|---|---|---|
| [Lumicore CLI](https://github.com/andyshinn/lumicore-cli) | `brew install --HEAD andyshinn/lumicore/lumicore` | Not released yet, so only `--HEAD` works |
| Lumicore Desktop | | Planned |

`--HEAD` compiles the newest code, and `brew upgrade --fetch-HEAD lumicore` updates it. After the first release, the command without
`--HEAD` installs the latest release on macOS and Linux. For other ways to install, see the
[CLI](https://github.com/andyshinn/lumicore-cli#install).

`Formula/lumicore.rb` is written by the release of the program, so do not edit it here. Please report problems in the
repository of the program.
