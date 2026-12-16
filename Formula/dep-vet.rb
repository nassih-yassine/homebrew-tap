class DepVet < Formula
  desc "Check a dependency's risk before it enters your lockfile"
  homepage "https://github.com/nassih-yassine/Dep-Vet"
  version "1.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.8.0/dep-vet-aarch64-apple-darwin.tar.xz"
      sha256 "3cd6e4538d3d9723ea79e871298f4d29092b6be64e25a1ab8f14a2a6f3387714"
    else
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.8.0/dep-vet-x86_64-apple-darwin.tar.xz"
      sha256 "6fa244251c0a38997c4cb8320275d1d268b8aa4f22ca66c1a11eb8213510b07b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.8.0/dep-vet-aarch64-unknown-linux-musl.tar.xz"
      sha256 "6a85586d69c0d65665e08f307be41b339717b11c470905e6d80d102e1bd4f83e"
    else
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.8.0/dep-vet-x86_64-unknown-linux-musl.tar.xz"
      sha256 "de7eeaacc1c0d260e497c003fb201007774f2e66529e842c94b3c81e47bfdd9c"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "dep-vet"
  end

  test do
    assert_match "dep-vet 1.8.0", shell_output("#{bin}/dep-vet --version")
  end
end
