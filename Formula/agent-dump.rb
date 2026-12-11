class AgentDump < Formula
  desc "Export and search AI coding assistant sessions"
  homepage "https://github.com/xingkaixin/agent-dump"
  version "1.2.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xingkaixin/agent-dump/releases/download/v1.2.14/agent-dump-darwin-arm64"
      sha256 "e8abf228c671d24fd3dac81c5c41f5e62174bdf0c196faf7257d8e11ecf99b54"
    end
    on_intel do
      url "https://github.com/xingkaixin/agent-dump/releases/download/v1.2.14/agent-dump-darwin-x64"
      sha256 "6766d9b163bd809a4ee652c1f25ec3e43060d840f50922a527cac18d6211d711"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/xingkaixin/agent-dump/releases/download/v1.2.14/agent-dump-linux-x64"
    sha256 "d5e9d2437d82b4264c385ff7c3de17e60c0df2018af78f05866270589cf49d5b"
  end

  def install
    bin.install Dir["agent-dump-*"].fetch(0) => "agent-dump"
  end

  test do
    assert_match "agent-dump #{version}", shell_output("#{bin}/agent-dump --version")
    assert_match "Usage:", shell_output("#{bin}/agent-dump --help")
  end
end
