class ArcanumMcp < Formula
  desc "MCP server that lets an AI agent operate Arcanum"
  homepage "https://github.com/arcanumruna/homebrew-tap"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/arcanumruna/homebrew-tap/releases/download/arcanum-mcp-v0.1.0/arcanum-mcp-0.1.0-darwin-arm64.tar.gz"
      sha256 "fb2fa7e172154bda213bdc8562fdc37ba4cb29563c7e5fd673899d199e00f79f"
    end
    on_intel do
      url "https://github.com/arcanumruna/homebrew-tap/releases/download/arcanum-mcp-v0.1.0/arcanum-mcp-0.1.0-darwin-amd64.tar.gz"
      sha256 "2aab9f3edbb0fc1659be764f9d2cfded25c51928e26aa33f93727ac936549ae8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arcanumruna/homebrew-tap/releases/download/arcanum-mcp-v0.1.0/arcanum-mcp-0.1.0-linux-arm64.tar.gz"
      sha256 "681bac2eaf236e89fde51558555d906c73cefe528c69d2a3008e96d429c5cc57"
    end
    on_intel do
      url "https://github.com/arcanumruna/homebrew-tap/releases/download/arcanum-mcp-v0.1.0/arcanum-mcp-0.1.0-linux-amd64.tar.gz"
      sha256 "20a7c4f148a546fa6e26768c2de8ab77e18fbf2983b45853cab0624583ae046f"
    end
  end

  def install
    bin.install "arcanum-mcp"
  end

  test do
    assert_match "arcanum-mcp #{version}", shell_output("#{bin}/arcanum-mcp --version")
  end
end
