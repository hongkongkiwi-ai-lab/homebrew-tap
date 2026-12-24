# `arc`, the command line front end of ai-remote-computer. `scripts/update-formula.rb`
# rewrites the version, URLs and checksums from the project's releases.
class Arc < Formula
  desc "Command line front end (`arc`) for ai-remote-computer"
  homepage "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer"
  version "0.1.2"
  license all_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.1.2/arc-0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "6e6c76b82236572f4ceea16c446d8aabe13ee28caa4abe634767ff85427b64bb"
    else
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.1.2/arc-0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "ccb20ceb3ada5a10366865091edebeb55efe80632b1249284d344129a2dd3732"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.1.2/arc-0.1.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0384a33ea9db840d543743b0f6bc664e1593a7acc376c98ee09ddff27cd8b7a6"
    else
      url "https://github.com/hongkongkiwi-ai-lab/ai-remote-computer/releases/download/v0.1.2/arc-0.1.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9ddf1008c2ecd107fc77cca75073dfdd812e3ac9ce8e47a1ff75bff88008c9ba"
    end
  end

  def install
    bin.install "arc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arc --version")
  end
end
