class Kit < Formula
  desc "Content-addressed VCS for creative work"
  homepage "https://github.com/officialunofficial/kit"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/officialunofficial/kit/releases/download/v0.12.0/kit-0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "d26a0ec37eaf525588b73086c26fe2032985ea1fc18de05e389eb3c2dd4fb2ce"
    end
    on_intel do
      url "https://github.com/officialunofficial/kit/releases/download/v0.12.0/kit-0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "e0a7d542e5165987f9e2e281a545c238e3cbdfc44eee596f1a451ff8939d6d7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/officialunofficial/kit/releases/download/v0.12.0/kit-0.12.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f86baa1631c28ae9fee10f9d11d775c8dd911dd9623707b9f4efb6adf8f2031f"
    end
    on_intel do
      url "https://github.com/officialunofficial/kit/releases/download/v0.12.0/kit-0.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1a850c4d818b122bbdd78c8e5bd898437ed64c6f545a9c3ff8c6006185a405d"
    end
  end

  def install
    bin.install "kit"
    man1.install "share/man/man1/kit.1"
    bash_completion.install "share/completions/kit.bash" => "kit"
    zsh_completion.install "share/completions/_kit"
    fish_completion.install "share/completions/kit.fish"
  end

  test do
    assert_match "kit #{version}", shell_output("#{bin}/kit --version")
  end
end
