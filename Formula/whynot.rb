# Written by update.sh. Change that file instead.
class Whynot < Formula
  desc "Find out why a command works in your terminal but fails in cron or CI"
  homepage "https://github.com/thecodeworm/whynot"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.2.0/whynot-darwin-arm64"
      sha256 "97a967a070455b7b5d90b4066a66521027c340e6d54980b63d93579678808836"
    end
    on_intel do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.2.0/whynot-darwin-amd64"
      sha256 "a7ac1d970f63896fafef7ea05444661fc04112178ad0dd4a29d24c1dddd1f290"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.2.0/whynot-linux-arm64"
      sha256 "c9942cf8a692190d52f134820eb4499908132719dfb5590d714fd917090e1ab8"
    end
    on_intel do
      url "https://github.com/thecodeworm/whynot/releases/download/v0.2.0/whynot-linux-amd64"
      sha256 "caa42a4afaca3e3bcaa44620be1cfe7bcb5bab932f605b19f0ecac3d046d3d3e"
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
