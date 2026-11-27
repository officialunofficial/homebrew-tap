class Kit < Formula
  desc "Content-addressed VCS for creative work"
  homepage "https://github.com/officialunofficial/kit"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/officialunofficial/kit/releases/download/v0.11.1/kit-0.11.1-aarch64-apple-darwin.tar.gz"
      sha256 "c0fccef6453d39a6d43759d5f885d7fa47b4d733fd3518589ac28857df5d5230"
    end
    on_intel do
      url "https://github.com/officialunofficial/kit/releases/download/v0.11.1/kit-0.11.1-x86_64-apple-darwin.tar.gz"
      sha256 "f70efa314eeeb4f3831390b376c3963e6cb137861630beaefd606d72f6727f66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/officialunofficial/kit/releases/download/v0.11.1/kit-0.11.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3790c007c7d8f71ddc5cd10ead763854578426baddb7281b3518f478012fa59c"
    end
    on_intel do
      url "https://github.com/officialunofficial/kit/releases/download/v0.11.1/kit-0.11.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "abcfb9392ac92d2a75309e960dfe6151f41385ec3d900be826d9181f96cfe016"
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
