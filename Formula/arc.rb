# `arc`, the command line front end of ai-remote-computer. `scripts/update-formula.rb`
# rewrites the version, URLs and checksums from the project's releases.
class Arc < Formula
  desc "Command line front end (`arc`) for ai-remote-computer"
  homepage "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer"
  version "0.3.0"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.3.0/arc-0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "41d524c21d68c5235aa4791bc11ace93bce3aeb527773784f5c062e46d6745f1"
    else
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.3.0/arc-0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "cb5cab0ed40db1461a9c9dda7d718e036d29c0a647d1ba2e720d12b2f0b73866"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.3.0/arc-0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8bb9b238189d223a6f2ab1d9be90d886c92dff0f3d23985e5cd8b516da3ad05b"
    else
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.3.0/arc-0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2128e620e1cd0c9fc2a67174e1925ff9637681a08b6e4c60edd93db22a8e0c3e"
    end
  end

  def install
    bin.install "arc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arc --version")
  end
end
