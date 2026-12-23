# hongkongkiwi-ai-lab tap

Homebrew tap for the command line tools of [hongkongkiwi-ai-lab](https://github.com/hongkongkiwi-ai-lab). Every formula installs the prebuilt release binary for your platform (macOS Intel or Apple silicon, Linux x86-64 or arm64).

## Formulas

| Formula | Installs | Upstream | Install |
| --- | --- | --- | --- |
| [`arc`](Formula/arc.rb) | `arc`, the command line front end of ai-remote-computer | [ai-remote-computer](https://github.com/hongkongkiwi-ai-lab/ai-remote-computer) | `brew install hongkongkiwi-ai-lab/tap/arc` |
| [`cookie-bridge`](Formula/cookie-bridge.rb) | `cookie-bridge` | [cookie-bridge](https://github.com/hongkongkiwi-ai-lab/cookie-bridge) | `brew install hongkongkiwi-ai-lab/tap/cookie-bridge` |
| [`pass-the-crumbs`](Formula/pass-the-crumbs.rb) | `crumbs` | [pass-the-crumbs](https://github.com/hongkongkiwi-ai-lab/pass-the-crumbs) | `brew install hongkongkiwi-ai-lab/tap/pass-the-crumbs` |
| [`qroute`](Formula/qroute.rb) | `qroute` | [ai-browser-search](https://github.com/hongkongkiwi-ai-lab/ai-browser-search) | `brew install hongkongkiwi-ai-lab/tap/qroute` |
| [`rd-mcp`](Formula/rd-mcp.rb) | `rd-mcp` and `rd-mcp-devices` | [rustdesk-ai-remote](https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote) | `brew install hongkongkiwi-ai-lab/tap/rd-mcp` |

Each command taps this repository on first use. To upgrade, run `brew update` and then `brew upgrade <formula>`.

`arc` is the command line front end of [ai-remote-computer](https://github.com/hongkongkiwi-ai-lab/ai-remote-computer): remote desktops over VNC, macOS Screen Sharing, RDP and RustDesk for AI agents, through MCP and REST. OCR needs `tesseract` and the SSH companion needs `openssh`; both are available from Homebrew if the version on the machine is too old or missing.

Please report problems in the main repository of the tool, not here.

## Keeping formulas current

[sources.yml](sources.yml) names, for every formula, the repository it is built from and how that repository's release assets are named. [auto-update.yml](.github/workflows/auto-update.yml) runs [scripts/update-formula.rb](scripts/update-formula.rb) once a day and on demand (Actions tab, with an optional formula and tag), makes one commit per formula that changed, and then starts a Formula CI run, because GitHub starts none for commits made with the workflow's own token.

The script reads the upstream's latest or a given release through the GitHub API, requires the release's `SHA256SUMS` to list every asset the formula installs and every download to match it, and then rewrites only the `version`, `url` and `sha256` lines. A formula is left untouched when any check fails.

```sh
ruby scripts/update-formula.rb                 # every formula, latest release
ruby scripts/update-formula.rb rd-mcp v0.5.0   # one formula, a given release
ruby scripts/update-formula.rb --check         # report only; exit status 1 when out of date
```

If Homebrew 6 or newer refuses a formula installed by its short name, trust it first: `brew trust --formula hongkongkiwi-ai-lab/tap/<formula>`.
