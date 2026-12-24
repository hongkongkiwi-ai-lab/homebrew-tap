# `arc`, the command line front end of ai-remote-computer. `scripts/update-formula.rb`
# rewrites the version, URLs and checksums from the project's releases.
class Arc < Formula
  desc "Command line front end (`arc`) for ai-remote-computer"
  homepage "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer"
  version "0.2.0"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.2.0/arc-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "44596773127d2f306ff1fbfb4d71415db3f82b09bab55dd35a1ad47d65585e22"
    else
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.2.0/arc-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "f8299a8e39d6cc56faa3301fffcd842f58f30d341ffa70070608398cfa37bc69"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.2.0/arc-0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6f76974b55335a6b04e09e01295096ab3b41ceea05ce1b754e9d56bb01183cc1"
    else
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.2.0/arc-0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "80d174573d4c2f56ba880635dbe996d4ac25f6d1f09c508ebe35310b5e80b77c"
    end
  end

  def install
    bin.install "arc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arc --version")
  end
end
