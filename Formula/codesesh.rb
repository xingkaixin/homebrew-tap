class Codesesh < Formula
  desc "Browse local AI coding sessions"
  homepage "https://codesesh.xingkaixin.me"
  version "1.6.5"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/xingkaixin/codesesh/releases/download/v1.6.5/codesesh-1.6.5-aarch64-apple-darwin.tar.gz"
    sha256 "7a07b0aecdfa2b240f22d748a4316ff50b3aea9f169b18fe9c777b35d68c804d"
  end

  on_intel do
    url "https://github.com/xingkaixin/codesesh/releases/download/v1.6.5/codesesh-1.6.5-x86_64-apple-darwin.tar.gz"
    sha256 "6bc8442a5d0ed1773c0cf8f8d8a4168b470966e715ce3b85fb2a066122f3da4c"
  end

  def install
    bin.install "codesesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codesesh --version")
    assert_match "Usage:", shell_output("#{bin}/codesesh --help")
  end
end
