class DepVet < Formula
  desc "Check a dependency's risk before it enters your lockfile"
  homepage "https://github.com/nassih-yassine/Dep-Vet"
  version "1.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.10.0/dep-vet-aarch64-apple-darwin.tar.xz"
      sha256 "75a85ecb59d37247137710429ba2ab53a1a45348cea0039922564e2168fa5f16"
    else
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.10.0/dep-vet-x86_64-apple-darwin.tar.xz"
      sha256 "78569dd66d3606438c9749882e070c2ceb8fe1cfb36b1cb683956523283b4b39"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.10.0/dep-vet-aarch64-unknown-linux-musl.tar.xz"
      sha256 "60fd815529d8a48a882b68190fef9920e6e616dc677ab146f0eb5f5183aaea9c"
    else
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.10.0/dep-vet-x86_64-unknown-linux-musl.tar.xz"
      sha256 "b24c276b2dd1e8b1e8f452dd8997b6086d9d185072f1324c8efbc15b64078c57"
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
    assert_match "dep-vet 1.10.0", shell_output("#{bin}/dep-vet --version")
  end
end
