class Qroute < Formula
  desc "Zero-hosting single-binary local smart search router"
  homepage "https://github.com/hongkongkiwi-ai-lab/ai-browser-search"
  version "0.1.0"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  head do
    url "https://github.com/hongkongkiwi-ai-lab/ai-browser-search.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/hongkongkiwi-ai-lab/ai-browser-search/releases/download/v0.1.0/qroute-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "8b5f634b04bcad10bb6e00e83a05bb7f9bd9b0406ed42840c9e3a7f01d5bd425"
    end
    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/ai-browser-search/releases/download/v0.1.0/qroute-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "98aca60841ee97a8f84fb80d107c8a39e5ca18b176207b7b282b5262ee13d75f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hongkongkiwi-ai-lab/ai-browser-search/releases/download/v0.1.0/qroute-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dbb9c4017624c3f94134e6414d9f900275c4dc93dee73f2b7678a6ba73033ba6"
    end
    on_intel do
      url "https://github.com/hongkongkiwi-ai-lab/ai-browser-search/releases/download/v0.1.0/qroute-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "47c7645d522bcf1da5d7720caf8bf9e617a33421554bca8c8f508ced20c60ada"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "qroute"
    end
  end

  def caveats
    <<~EOS
      Quick start:
        qroute --version
        qroute doctor
        qroute serve

      Point your browser's custom search engine to:
        http://127.0.0.1:4190/?q=%s

      Privacy firewall blocks sensitive queries before any Stage 3 cloud LLM call.
    EOS
  end

  test do
    assert_match "qroute", shell_output("#{bin}/qroute --version")
    assert_match "doctor", shell_output("#{bin}/qroute --help")
  end
end
