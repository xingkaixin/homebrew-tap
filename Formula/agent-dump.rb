class AgentDump < Formula
  desc "Export and search AI coding assistant sessions"
  homepage "https://github.com/xingkaixin/agent-dump"
  version "1.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/xingkaixin/agent-dump/releases/download/v1.3.2/agent-dump-darwin-arm64"
      sha256 "af9cdf950c32542eaa398ffe865a5ea4da1776753aecc655112dfb0e859ab450"
    end
    on_intel do
      url "https://github.com/xingkaixin/agent-dump/releases/download/v1.3.2/agent-dump-darwin-x64"
      sha256 "84bf5e38ebf80d15333a7ef72804850e1a66a1f441e811ef7722d193a968eff6"
    end
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/xingkaixin/agent-dump/releases/download/v1.3.2/agent-dump-linux-x64"
    sha256 "939740732f74e39538caf9de45638c659626af36e79415a03a3aeb44e323cf0e"
  end

  def install
    bin.install Dir["agent-dump-*"].fetch(0) => "agent-dump"
  end

  test do
    assert_match "agent-dump #{version}", shell_output("#{bin}/agent-dump --version")
    assert_match "Usage:", shell_output("#{bin}/agent-dump --help")
  end
end
