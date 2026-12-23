class CookieBridge < Formula
  desc "Move browser logins between Chromium, Firefox, and AI browsers"
  homepage "https://github.com/hongkongkiwi-ai-lab/cookie-bridge"
  version "0.7.0"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  head do
    url "https://github.com/hongkongkiwi-ai-lab/cookie-bridge.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/hongkongkiwi-ai-lab/cookie-bridge/releases/download/v0.7.0/cookie-bridge-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "d962891ff9c90f21cfcb17a5f4770b77c1d56c07f26f4588f11510fa84df516e"
    end
    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/cookie-bridge/releases/download/v0.7.0/cookie-bridge-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "b58ecad31320fca5aa82466618f3c4cba6e74d34e80ccc8b047cd2ce7fa04644"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hongkongkiwi-ai-lab/cookie-bridge/releases/download/v0.7.0/cookie-bridge-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10b43e979392e6ce28e33d67458d7716fc3e90d243710463acf289c7ed77b3ea"
    end
    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/cookie-bridge/releases/download/v0.7.0/cookie-bridge-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "54d854c60abc7dc621feeede3127d3e64b94c7710fde13f96abdeed2c7be0c5c"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "cookie-bridge"
    end
  end

  def caveats
    <<~EOS
      Quick start:
        cookie-bridge --version
        cookie-bridge browsers
        cookie-bridge doctor

      Treat cookies as credentials. 1Password domains are always blocked.
    EOS
  end

  test do
    assert_match "cookie-bridge", shell_output("#{bin}/cookie-bridge --version")
    assert_match "sync", shell_output("#{bin}/cookie-bridge --help")
  end
end
