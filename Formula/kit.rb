class Kit < Formula
  desc "Content-addressed VCS for creative work"
  homepage "https://github.com/officialunofficial/kit"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/officialunofficial/kit/releases/download/v0.10.0/kit-0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "1a8a26dcade12c70c6df8a35678a337328b03bb586fe05ceda59e7b9ef27f676"
    end
    on_intel do
      url "https://github.com/officialunofficial/kit/releases/download/v0.10.0/kit-0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "2ebc9586b54d58fb9dcd42749337c7ebaef337daed12237e9a22b32c52135a1d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/officialunofficial/kit/releases/download/v0.10.0/kit-0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cd30f4678ec2bbec3ffb640f303f628f381174c988f224e4d391b8ae8ac1ab0f"
    end
    on_intel do
      url "https://github.com/officialunofficial/kit/releases/download/v0.10.0/kit-0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a7b295b8bf52d5498093af9032388bffe32eedaa9f79044ad3a77df296b281cf"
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
