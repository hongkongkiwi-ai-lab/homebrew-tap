# `arc`, the command line front end of ai-remote-computer. `scripts/update-formula.rb`
# rewrites the version, URLs and checksums from the project's releases.
class Arc < Formula
  desc "Command line front end (`arc`) for ai-remote-computer"
  homepage "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer"
  version "0.4.0"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.4.0/arc-0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "737bf48cbe83ea1697caf90de4da9145ff81da38f5c37e5c18da6899a4d9d9b7"
    else
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.4.0/arc-0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "bffab3fc5befe0ee930d75cba312c7f0d5e5a2ca84869aad186918d5c8332cea"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.4.0/arc-0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3c22908d2282f32a01d01d2d7682171336eb1c03cbdf36622877c63a2909cb1d"
    else
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.4.0/arc-0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "49179cdab373dc5062891db68474ac1301ab8f4db3cc9ec961d965d017b37504"
    end
  end

  def install
    bin.install "arc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arc --version")
  end
end
