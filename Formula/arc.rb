# Packaging for ai-remote-computer. `packaging/homebrew/update.sh <version>` rewrites
# the version, URLs and checksums after a release; the tap publishes this file as
# Formula/arc.rb.
class Arc < Formula
  desc "Command line front end (`arc`) for ai-remote-computer"
  homepage "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer"
  version "0.1.1"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.1.1/arc-0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "c01a9cd71f25b0fc0750738eb7058df7b5f13b1ca42ce08b4ed9f30c8aeccdac"
    else
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.1.1/arc-0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "bfc51b442ea13d0c56a56afc3ef8342d1f29a4761e6033c6fdc987e40caec3c7"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.1.1/arc-0.1.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "346146c9a0dc5ea632a2d376bedb76ccacb06de028010c58d1b1da6909f9e94e"
    else
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.1.1/arc-0.1.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "eecad29c0c9d2fd3d85526cb037fef1eb294fa0df4bce9275418a529cac6eb58"
    end
  end

  def install
    bin.install "arc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arc --version")
  end
end
