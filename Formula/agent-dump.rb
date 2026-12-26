class AgentDump < Formula
  desc "Export and search AI coding assistant sessions"
  homepage "https://github.com/xingkaixin/agent-dump"
  version "1.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xingkaixin/agent-dump/releases/download/v1.3.1/agent-dump-darwin-arm64"
      sha256 "ba6674f55b7a5dd6d55a7568beca9005f2889aaa56e08af87be0c2ff99d25d51"
    end
    on_intel do
      url "https://github.com/xingkaixin/agent-dump/releases/download/v1.3.1/agent-dump-darwin-x64"
      sha256 "698418a2848617c8fd57d712b8dc0988c3d9b1990793b548c4fe2a619ed49718"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/xingkaixin/agent-dump/releases/download/v1.3.1/agent-dump-linux-x64"
    sha256 "4ea59a07c207bafa6c67dd6506f7f30c4f7fdb376113b2fd5981003bbfb54d80"
  end

  def install
    bin.install Dir["agent-dump-*"].fetch(0) => "agent-dump"
  end

  test do
    assert_match "agent-dump #{version}", shell_output("#{bin}/agent-dump --version")
    assert_match "Usage:", shell_output("#{bin}/agent-dump --help")
  end
end
