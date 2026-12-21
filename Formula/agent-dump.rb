class AgentDump < Formula
  desc "Export and search AI coding assistant sessions"
  homepage "https://github.com/xingkaixin/agent-dump"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xingkaixin/agent-dump/releases/download/v1.3.0/agent-dump-darwin-arm64"
      sha256 "508718123649230426565c8a74dfc6f59a704ea4eecf76666bdee79870998d14"
    end
    on_intel do
      url "https://github.com/xingkaixin/agent-dump/releases/download/v1.3.0/agent-dump-darwin-x64"
      sha256 "ed8ae160514ce72895c9b52f7702eb5e9c698a57ce05317203086882388b21f2"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/xingkaixin/agent-dump/releases/download/v1.3.0/agent-dump-linux-x64"
    sha256 "658c0686fd04442cd422b364881849cea2144521c6d468a4d81e84121f12721e"
  end

  def install
    bin.install Dir["agent-dump-*"].fetch(0) => "agent-dump"
  end

  test do
    assert_match "agent-dump #{version}", shell_output("#{bin}/agent-dump --version")
    assert_match "Usage:", shell_output("#{bin}/agent-dump --help")
  end
end
