class OpenformMcp < Formula
  desc "Pure-Rust stdio MCP server for OpenForm backed by Cloudflare D1/R2 or SQLite"
  homepage "https://github.com/hongkongkiwi-ai-lab/openform-mcp"
  version "0.1.0"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  head do
    url "https://github.com/hongkongkiwi-ai-lab/openform-mcp.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/hongkongkiwi-ai-lab/openform-mcp/releases/download/v0.1.0/openform-mcp-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "072e1e4e32b7aa6ae4aa6091681ab075e2e86ef8f1af1e5cf1485d26abf5220d"
    end

    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/openform-mcp/releases/download/v0.1.0/openform-mcp-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "7b2bd71c136dfc30937c0945ff4d060fbb0210aa633b02703b39af77610fdadc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hongkongkiwi-ai-lab/openform-mcp/releases/download/v0.1.0/openform-mcp-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ed2b59cd24dac937528976a492bcc31c9771575f8c5e9bb07abf9f6d3beced85"
    end

    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/openform-mcp/releases/download/v0.1.0/openform-mcp-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b48a5f8a3506b1dfca3b999231fc99719779d2fb8a1d87e484dc20ac36f001a"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "openform-mcp"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/openform-mcp --version")
    assert_match "openform-mcp", shell_output("#{bin}/openform-mcp --help")
  end
end
