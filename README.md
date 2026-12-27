![Homebrew  /  macOS + Linux · The lab tap](.github/readme.svg)

# Hongkongkiwi AI Lab Homebrew Tap

**Install the lab’s command-line tools on macOS or Linux.** Homebrew selects the prebuilt release for Apple silicon, Intel, Linux ARM64 or Linux x86-64.

[Formulas](#formulas) · [Upgrade](#upgrade) · [Release checks](#keeping-formulas-current)

Try the search router with a local test query.

```sh
brew install hongkongkiwi-ai-lab/tap/qroute
qroute test "tokio-rs/axum" --no-llm
```

## Formulas

Each install command adds the tap automatically. The first column opens the project guide and the second opens the formula.

| Project guide | Command | Install |
| --- | --- | --- |
| [Remote desktops for agents](https://github.com/hongkongkiwi-ai-lab/ai-remote-computer) | [`arc`](Formula/arc.rb) | `brew install hongkongkiwi-ai-lab/tap/arc` |
| [Browser session transfer](https://github.com/hongkongkiwi-ai-lab/cookie-bridge) | [`cookie-bridge`](Formula/cookie-bridge.rb) | `brew install hongkongkiwi-ai-lab/tap/cookie-bridge` |
| [Source-linked project notes](https://github.com/hongkongkiwi-ai-lab/pass-the-crumbs) | [`crumbs`](Formula/pass-the-crumbs.rb) | `brew install hongkongkiwi-ai-lab/tap/pass-the-crumbs` |
| [Lumen notes and GitHub vaults](https://github.com/hongkongkiwi-ai-lab/lumen-mcp) | [`lumen-mcp`](Formula/lumen-mcp.rb) | `brew install hongkongkiwi-ai-lab/tap/lumen-mcp` |
| [OpenForm forms and submissions](https://github.com/hongkongkiwi-ai-lab/openform-mcp) | [`openform-mcp`](Formula/openform-mcp.rb) | `brew install hongkongkiwi-ai-lab/tap/openform-mcp` |
| [Scoped vault access](https://github.com/hongkongkiwi-ai-lab/password-manager-mcp) | [`password-manager-mcp`](Formula/password-manager-mcp.rb) | `brew install hongkongkiwi-ai-lab/tap/password-manager-mcp` |
| [Local search routing](https://github.com/hongkongkiwi-ai-lab/ai-browser-search) | [`qroute`](Formula/qroute.rb) | `brew install hongkongkiwi-ai-lab/tap/qroute` |
| [RustDesk gateway and `rd-mcp-devices`](https://github.com/hongkongkiwi-ai-lab/rustdesk-ai-remote) | [`rd-mcp`](Formula/rd-mcp.rb) | `brew install hongkongkiwi-ai-lab/tap/rd-mcp` |

## Upgrade

Run `brew update` followed by `brew upgrade <formula>`. Use the formula name at the end of the install command. For example, the command `crumbs` comes from `pass-the-crumbs`.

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
