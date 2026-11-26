class Kit < Formula
  desc "Content-addressed VCS for creative work"
  homepage "https://github.com/officialunofficial/kit"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/officialunofficial/kit/releases/download/v0.11.0/kit-0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "7fb38f4d9fc407810a6eac3c2076f9241a71549259d69d0ff4f6ee8743d3e5b4"
    end
    on_intel do
      url "https://github.com/officialunofficial/kit/releases/download/v0.11.0/kit-0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "1e686f8e470f27093d76b6d6ff76bd5f1aa91ad9febc849c1073996bf25b7205"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/officialunofficial/kit/releases/download/v0.11.0/kit-0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9aefeebc452835378c8da49a0a8c1dfb2777bb558e53f1be065e9941405f6081"
    end
    on_intel do
      url "https://github.com/officialunofficial/kit/releases/download/v0.11.0/kit-0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cfe04204e0fb3022a182cc1e98f6775d3b20bc02c5207eda49c6d98935dbbabc"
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
