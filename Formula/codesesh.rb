class Codesesh < Formula
  desc "Browse local AI coding sessions"
  homepage "https://codesesh.xingkaixin.me"
  version "1.5.4"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/xingkaixin/codesesh/releases/download/v1.5.4/codesesh-1.5.4-aarch64-apple-darwin.tar.gz"
    sha256 "030f9409b25bffce3f4e22a641cb822859a3aa3439dfb9420517252883e933f1"
  end

  on_intel do
    url "https://github.com/xingkaixin/codesesh/releases/download/v1.5.4/codesesh-1.5.4-x86_64-apple-darwin.tar.gz"
    sha256 "75f2e7b6b7018257333c7c676ceb14d0d2db8d26039413327beee68ab571d728"
  end

  def install
    bin.install "codesesh"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/codesesh --version")
    assert_match "Usage:", shell_output("#{bin}/codesesh --help")
  end
end
