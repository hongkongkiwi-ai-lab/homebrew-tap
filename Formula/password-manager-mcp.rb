class PasswordManagerMcp < Formula
  desc "Self-hosted multi-provider password manager MCP broker (1Password + Bitwarden)"
  homepage "https://github.com/hongkongkiwi-ai-lab/password-manager-mcp"
  version "0.4.0"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  head do
    url "https://github.com/hongkongkiwi-ai-lab/password-manager-mcp.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/hongkongkiwi-ai-lab/password-manager-mcp/releases/download/v0.4.0/password-manager-mcp-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "82702dbe9dd26442ddfd8c85ffd65baad1441d4371b97f405c96bdf50f9cd64a"
    end
    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/password-manager-mcp/releases/download/v0.4.0/password-manager-mcp-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "5783d32ed6c0c00e387131ee13beb7fb9fd84835faac45260e9ef3e7cff5464c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hongkongkiwi-ai-lab/password-manager-mcp/releases/download/v0.4.0/password-manager-mcp-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "07e79561f5f01f05c0da77c98eaf00c0c459d09ccde3761fd003c576e9b29519"
    end
    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/password-manager-mcp/releases/download/v0.4.0/password-manager-mcp-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fbbac4a3325c53fe46df85681ec72aba2924e9fecb5631ddde96a160e07306b8"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "password-manager-mcp"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/password-manager-mcp --version")
    assert_match "password-manager-mcp", shell_output("#{bin}/password-manager-mcp --help")
  end
end
