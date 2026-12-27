class Rune < Formula
  desc "Command-line client for Rune: QL console, schemas, catalog and security"
  homepage "https://github.com/arcanumruna/homebrew-tap"
  version "0.1.15"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/arcanumruna/homebrew-tap/releases/download/rune-v0.1.15/rune-0.1.15-darwin-arm64.tar.gz"
      sha256 "44d62332fca39848755d20052e5f13141bfc56ca70989ec2cd656840c56d7b5b"
    end
    on_intel do
      url "https://github.com/arcanumruna/homebrew-tap/releases/download/rune-v0.1.15/rune-0.1.15-darwin-amd64.tar.gz"
      sha256 "644c94198d72d95e3eb2c6a0a6c3cc481be4949b365683762e8aab299e1f58b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arcanumruna/homebrew-tap/releases/download/rune-v0.1.15/rune-0.1.15-linux-arm64.tar.gz"
      sha256 "07b5bd24e9c412997103eed5f100bc570de9d755a105e93fc995bb0a48a0a32d"
    end
    on_intel do
      url "https://github.com/arcanumruna/homebrew-tap/releases/download/rune-v0.1.15/rune-0.1.15-linux-amd64.tar.gz"
      sha256 "ef59005de611185c761eed8f04d1ca7af32a3f731086f6289c373395e257a17f"
    end
  end

  conflicts_with "rune", because: "both install a `rune` binary"

  def install
    bin.install "rune"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/rune 2>&1", 1)
    refute_match "live mode requires", shell_output("#{bin}/rune schema list --broker 127.0.0.1:1 2>&1", 1)
  end
end
