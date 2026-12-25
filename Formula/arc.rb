# `arc`, the command line front end of ai-remote-computer. `scripts/update-formula.rb`
# rewrites the version, URLs and checksums from the project's releases.
class Arc < Formula
  desc "Command line front end (`arc`) for ai-remote-computer"
  homepage "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer"
  version "0.5.0"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.5.0/arc-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "6502e196d9ba54e669b820b8ad022bf577836ef5f74f03063f08d43cd1aa8726"
    else
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.5.0/arc-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "a13cefa2d49af74947f07feb543a231edb249a6b3bce4ffd64aaf02a5e476af9"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.5.0/arc-0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4638eee85ab4986bcd4380d342bbbc01411bf4e0afa2a6b3b9773c62842c9ddf"
    else
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.5.0/arc-0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "277e5ae706dc55497edc9edcdad1545eac179d199cc8029772993c3cc8ea9aeb"
    end
  end

  def install
    bin.install "arc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arc --version")
  end
end
