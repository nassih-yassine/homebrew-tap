class DepVet < Formula
  desc "Check a dependency's risk before it enters your lockfile"
  homepage "https://github.com/nassih-yassine/Dep-Vet"
  version "1.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.1.1/dep-vet-aarch64-apple-darwin.tar.xz"
      sha256 "81d0585bd8c98c36cc6f2ecd6b2ad68e688ddcb0a78576b4400927a7f26e3175"
    else
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.1.1/dep-vet-x86_64-apple-darwin.tar.xz"
      sha256 "75dcb49021258b9bd14d918343e2104b26fe791f8c4f1a70c2a3cff1e6881cd8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.1.1/dep-vet-aarch64-unknown-linux-musl.tar.xz"
      sha256 "b44b1a2ef84f598cf6a5994596d2932e25c075bd523a51c5d7cabebd1a8b270e"
    else
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.1.1/dep-vet-x86_64-unknown-linux-musl.tar.xz"
      sha256 "0d790191812615e41910858192a78ff9d144ae156d73c5d43611bf846ed7be38"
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
    assert_match "dep-vet 1.1.1", shell_output("#{bin}/dep-vet --version")
  end
end
