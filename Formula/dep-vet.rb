class DepVet < Formula
  desc "Check a dependency's risk before it enters your lockfile"
  homepage "https://github.com/nassih-yassine/Dep-Vet"
  version "1.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.9.0/dep-vet-aarch64-apple-darwin.tar.xz"
      sha256 "dddf42e1743e046b3d2d45eb601fdcc542f1902724298c198c46bda25754252e"
    else
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.9.0/dep-vet-x86_64-apple-darwin.tar.xz"
      sha256 "b2ef7a9b5a5ac1ffa2e81655030fca1c88fd7ac49e50987a16f9ad78b2cef279"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.9.0/dep-vet-aarch64-unknown-linux-musl.tar.xz"
      sha256 "136ccf3c2c6c6562c9d84ea829feaf0e6c8ab66b1edc2d032bfa468dcfde8b36"
    else
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.9.0/dep-vet-x86_64-unknown-linux-musl.tar.xz"
      sha256 "f08a4f9e9d92309ca0441dba55d8c47872b11a9aebaebb6b81de68c0bc143886"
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
    assert_match "dep-vet 1.9.0", shell_output("#{bin}/dep-vet --version")
  end
end
