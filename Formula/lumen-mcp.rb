class LumenMcp < Formula
  desc "Pure-Rust stdio MCP server for Lumen E2EE Notes and uselumen.com GitHub vaults"
  homepage "https://github.com/hongkongkiwi-ai-lab/lumen-mcp"
  version "0.1.0"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  head do
    url "https://github.com/hongkongkiwi-ai-lab/lumen-mcp.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/hongkongkiwi-ai-lab/lumen-mcp/releases/download/v0.1.0/lumen-mcp-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "8097838bfa3182360d32819c41f26126edfa661d678141d370a5a77cf7c6f49a"
    end

    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/lumen-mcp/releases/download/v0.1.0/lumen-mcp-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "3f6dbb648007d528033b48a58e631a9fc1ed4fd8dda91509fecad22b338e1e77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hongkongkiwi-ai-lab/lumen-mcp/releases/download/v0.1.0/lumen-mcp-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "551a6c3e327f626685d09a4ae34f0b2e947af94c5ea29b0d57ce6e427b0fb765"
    end

    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/lumen-mcp/releases/download/v0.1.0/lumen-mcp-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "238f5debf0f659ce97aca1e33b0c7670b66358cb813fdbd620b6716aafb6270e"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "lumen-mcp"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumen-mcp --version")
    assert_match "lumen-mcp", shell_output("#{bin}/lumen-mcp --help")
  end
end
