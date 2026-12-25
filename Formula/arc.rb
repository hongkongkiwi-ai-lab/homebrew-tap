# `arc`, the command line front end of ai-remote-computer. `scripts/update-formula.rb`
# rewrites the version, URLs and checksums from the project's releases.
class Arc < Formula
  desc "Command line front end (`arc`) for ai-remote-computer"
  homepage "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer"
  version "0.6.0"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.6.0/arc-0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "38e2be37092b77fbc74a33568f8be170ca70a3460ab2675290e6e6ff17530e1c"
    else
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.6.0/arc-0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "43b643bc94508c5820c31e369adb80b513bbbe9425af533abacccfb0dd746ecd"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.6.0/arc-0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "30fc4e30f4d4d59da5481093f444a1ac8cae8184f329f3c2c74b73b92c744c06"
    else
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.6.0/arc-0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6ae2ba5ddebcf6a76f975f2b61f33b5f154ee1ebcc2919a7d079705391d0b133"
    end
  end

  def install
    bin.install "arc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arc --version")
  end
end
