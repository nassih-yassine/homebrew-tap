class DepVet < Formula
  desc "Check a dependency's risk before it enters your lockfile"
  homepage "https://github.com/nassih-yassine/Dep-Vet"
  version "1.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.5.0/dep-vet-aarch64-apple-darwin.tar.xz"
      sha256 "4576971538cd1d999ca07307ac5747b8f10e737df3a9df453d00b504941399a7"
    else
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.5.0/dep-vet-x86_64-apple-darwin.tar.xz"
      sha256 "0defe2897b5d3606a1a7d7cadb5aa2ebd97b6bc226028ffe134a1a747b2d5f4e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.5.0/dep-vet-aarch64-unknown-linux-musl.tar.xz"
      sha256 "1af1d7baac2e2368fc2eb2a045e6ec5439b50e0992e70abb9273e6fa8130a0a0"
    else
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.5.0/dep-vet-x86_64-unknown-linux-musl.tar.xz"
      sha256 "d9bb683f1c4e65bc704b0d3e5df6165bb2b3e7dde34fbc2712b3e8ef1141a906"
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
    assert_match "dep-vet 1.5.0", shell_output("#{bin}/dep-vet --version")
  end
end
