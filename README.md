# hongkongkiwi-ai-lab tap

```sh
brew install hongkongkiwi-ai-lab/tap/arc
arc --version
```

`arc` is the command line front end of [ai-remote-computer](https://github.com/hongkongkiwi-ai-lab/ai-remote-computer): remote desktops over VNC, macOS Screen Sharing, RDP and RustDesk for AI agents, through MCP and REST.

The formula installs the release binary for your platform (Linux x86_64 or arm64, macOS Intel or Apple silicon). OCR needs `tesseract` and the SSH companion needs `openssh`; both are available from Homebrew if the version on the machine is too old or missing.

Please report problems in the main repository, not here. `Formula/arc.rb` is rewritten after each release by `packaging/homebrew/update.sh` in the main repository.
