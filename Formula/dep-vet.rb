class DepVet < Formula
  desc "Check a dependency's risk before it enters your lockfile"
  homepage "https://github.com/nassih-yassine/Dep-Vet"
  version "1.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.7.0/dep-vet-aarch64-apple-darwin.tar.xz"
      sha256 "e8a71719b2f10f9b68bb8d4b7226760f52531fa2541a8e46d716efc6d4bc3e10"
    else
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.7.0/dep-vet-x86_64-apple-darwin.tar.xz"
      sha256 "4b3f1dcda5af593a5c460f3afe7e4f3f013284b585fb7b5983ef99721d377081"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.7.0/dep-vet-aarch64-unknown-linux-musl.tar.xz"
      sha256 "13717a985436e3606350239c7e67008426af69f4999ea5741bbaec71bf69c02a"
    else
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.7.0/dep-vet-x86_64-unknown-linux-musl.tar.xz"
      sha256 "7b811cf27b614affcbf8bdc2fd9563df74795829b1495736f98a4092ae134b33"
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
    assert_match "dep-vet 1.7.0", shell_output("#{bin}/dep-vet --version")
  end
end
