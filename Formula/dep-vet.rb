class DepVet < Formula
  desc "Check a dependency's risk before it enters your lockfile"
  homepage "https://github.com/nassih-yassine/Dep-Vet"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.0.0/dep-vet-aarch64-apple-darwin.tar.xz"
      sha256 "a9af8cd1ddeb4b0bbea529b849f0fa036c57666189cdc484d78a7c70b3731afd"
    else
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.0.0/dep-vet-x86_64-apple-darwin.tar.xz"
      sha256 "3fffbecb8e07cf9470cf9297f068125c9c78e094cb8bf9038f61fd7732f3218f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.0.0/dep-vet-aarch64-unknown-linux-musl.tar.xz"
      sha256 "9a2078c6f31be7359a6d8afab301fb18f1f06c077d3aafdf27ac03c4ce42fa79"
    else
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.0.0/dep-vet-x86_64-unknown-linux-musl.tar.xz"
      sha256 "9e57cf353fca86f473fe61520b808b8452d9e31431dce21e99842334c8e3a754"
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
    assert_match "dep-vet 1.0.0", shell_output("#{bin}/dep-vet --version")
  end
end
