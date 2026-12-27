# Written by update.sh. Change that file instead.
class Whynot < Formula
  desc "Find out why a command works in your terminal but fails in cron or CI"
  homepage "https://github.com/thecodeworm/whynot"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.6.0/whynot-darwin-arm64"
      sha256 "39349ecc7d052c009acd01f50db014c6f51c5d917ce26c63d011a2aa9a092fa9"
    end
    on_intel do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.6.0/whynot-darwin-amd64"
      sha256 "df9cf1597ad7928819bd4c3bc8f00c5bffa3c13bad40fd6dc2ef3ad94c389b3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.6.0/whynot-linux-arm64"
      sha256 "a62f9fee358105cdfefaad9b46ffbf98d19326e692faa308c92a80e402ad978c"
    end
    on_intel do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.6.0/whynot-linux-amd64"
      sha256 "565a3e1af4b9885a78254f1c878b80ad5e095c4bf17f184e0496cb7039fdcfc3"
    end
  end

  resource "manual" do
    url "https://github.com/thecodeworm/whynot/releases/download/v0.6.0/whynot.1"
    sha256 "3a0ca76c55fd2fa7d824a671e723f0908ef1ea8d7fe0e01f7cbfab0566f7617d"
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
