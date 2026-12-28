class DepVet < Formula
  desc "Check a dependency's risk before it enters your lockfile"
  homepage "https://github.com/nassih-yassine/Dep-Vet"
  version "1.11.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.11.0/dep-vet-aarch64-apple-darwin.tar.xz"
      sha256 "fb21de40f4a2ffc5bc6b3005532e726d8862576309460fd4b6c15970b64866f9"
    else
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.11.0/dep-vet-x86_64-apple-darwin.tar.xz"
      sha256 "77c67d501d23b11433f171ff72d451d71ffbfff89b8d9daa3fcf915b9552d5be"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.11.0/dep-vet-aarch64-unknown-linux-musl.tar.xz"
      sha256 "d168579def6a704c0e2af5c4b1349d17f8d4ea73f47bb827e96291e03a5f448d"
    else
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.11.0/dep-vet-x86_64-unknown-linux-musl.tar.xz"
      sha256 "712b39d4f99edf4aaff76217df16759842d8afd87e8d54f563c1c5faee0abcb9"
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
    assert_match "dep-vet 1.11.0", shell_output("#{bin}/dep-vet --version")
  end
end
