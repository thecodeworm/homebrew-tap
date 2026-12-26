# Written by update.sh. Change that file instead.
class Whynot < Formula
  desc "Find out why a command works in your terminal but fails in cron or CI"
  homepage "https://github.com/thecodeworm/whynot"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.4.0/whynot-darwin-arm64"
      sha256 "fc069c5315893b108e91045e315905caebe8e59aac5016fa235020b07a3b5437"
    end
    on_intel do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.4.0/whynot-darwin-amd64"
      sha256 "8188caf298d3b394b8dc85514587b90bb1806790141e9577aab5facf0708bd5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.4.0/whynot-linux-arm64"
      sha256 "b2d4e15253b32c053739277e17997af24c53d8c3e63c99c42d81694cf48c7262"
    end
    on_intel do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.4.0/whynot-linux-amd64"
      sha256 "9bb8eb6c30c32ab164cd7557974629445c55a320fe88b17679112fb0bcf4e4f5"
    end
  end

  resource "manual" do
    url "https://github.com/thecodeworm/whynot/releases/download/v0.4.0/whynot.1"
    sha256 "03b1c570dde97da5fafeb37ae57798a1352faa46ae25b65a1f064fd21c67447a"
  end

  def install
    bin.install Dir["whynot-*"].first => "whynot"
    chmod 0755, bin/"whynot"
    generate_completions_from_executable(bin/"whynot", "completion", shells: [:bash, :zsh, :fish])
    resource("manual").stage { man1.install "whynot.1" }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whynot version")
    assert_match "It works there too", shell_output("#{bin}/whynot cron --yes -- true")
    assert_path_exists man1/"whynot.1"
  end
end
