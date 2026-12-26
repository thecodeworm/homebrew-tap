# Written by update.sh. Change that file instead.
class Whynot < Formula
  desc "Find out why a command works in your terminal but fails in cron or CI"
  homepage "https://github.com/thecodeworm/whynot"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.3.0/whynot-darwin-arm64"
      sha256 "aa24fa0d91cead82f234b9c865431b243a9616c3d44ad51d87de20b4c8984d62"
    end
    on_intel do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.3.0/whynot-darwin-amd64"
      sha256 "c2920a63c9c54113ff2e0c65380811186525b6e39ee9f3bf6e087819b568d584"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.3.0/whynot-linux-arm64"
      sha256 "b8e8977007820c76b932966ab8d0074f8601bef6b9473f443a5bbad7a91bcb48"
    end
    on_intel do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.3.0/whynot-linux-amd64"
      sha256 "44e17fec049d5bd2783b9be00f4fc1709554b163e8e76a459a40ab9e37b3a0c0"
    end
  end

  def install
    bin.install Dir["whynot-*"].first => "whynot"
    chmod 0755, bin/"whynot"
    generate_completions_from_executable(bin/"whynot", "completion", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whynot version")
    assert_match "It works there too", shell_output("#{bin}/whynot cron --yes -- true")
  end
end
