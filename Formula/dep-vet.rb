class DepVet < Formula
  desc "Check a dependency's risk before it enters your lockfile"
  homepage "https://github.com/nassih-yassine/Dep-Vet"
  version "1.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.6.0/dep-vet-aarch64-apple-darwin.tar.xz"
      sha256 "9fa2bd84824d0aede59904cdffa4fce825c345e05742cb2a90d6f868f140fa01"
    else
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.6.0/dep-vet-x86_64-apple-darwin.tar.xz"
      sha256 "ba0972a32caf7150881a091d6313afdea98164336b50bf5e817f5d869156ba35"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.6.0/dep-vet-aarch64-unknown-linux-musl.tar.xz"
      sha256 "7fa833bc4a8b3acfa75a589efe5599ff077c75504b26b017d55a54587665e813"
    else
      url "https://github.com/nassih-yassine/Dep-Vet/releases/download/v1.6.0/dep-vet-x86_64-unknown-linux-musl.tar.xz"
      sha256 "bba70ff3d8fde35052322d37d586473cf053b04484ede6063ba5aa5e84cf01d7"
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
    assert_match "dep-vet 1.6.0", shell_output("#{bin}/dep-vet --version")
  end
end
